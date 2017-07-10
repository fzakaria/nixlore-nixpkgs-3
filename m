From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 08:45:08 +0000
Message-ID: <27276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
We at nixcloud (uwap, qknight, aszlig mainly) are currently working towards a better email abstraction which covers: DKIM/DMARC/DNS-handling/postfix/dovecot/spamassassin and our goal is an easy to use abstraction called `nixcloud-mail` which combines all these different `nixos services`. 

###### Postfix changes
* removed hardcoded `master.cf` and `main.cf` defaults and replaced them by a system using attribute sets and submodules
* now every default value can easily be changed
* aliases now can use regexp via `aliasMapType` and `virtualMapType`
* automatically generate a beautifully formatted and indented `master.cf`
* added a generic HEADER filter with abstraction (header_checks)

###### Usage example

      # for sending emails (optional)
      services.postfix = {
        enable = true;
        enableHeaderChecks = true;
        masterConfig = {
          smtp_inet = {
            args = [ "-o" "content_filter=spamassassin" "-o" "smtp_bind_address=${ipAddress}" "-o" "smtp_bind_address6=${ip6Address}"];
          };
          spamassassin = { 
            command = "pipe"; 
            args = [ "user=spamd" "argv=${pkgs.spamassassin}/bin/spamc" "-f" "-e" "/run/wrappers/bin/sendmail" "-oi" "-f" ''''${sender}'' ''''${recipient}'' ];
            privileged = true; 
          }; 
        };
        headerChecks = [
          { pattern = "/^X-Spam(.*):/"; action = "IGNORE"; }
          { pattern = "/^\s*User-Agent/"; action = "IGNORE"; }
        ];
        setSendmail = true;
        hostname = "mail.nix.lt";
        destination = [
          "localhost"
        ];
        enableSubmission=true;
        submissionOptions = {
          "smtpd_tls_security_level" = "encrypt";
          "smtpd_sasl_auth_enable" = "yes";
          "smtpd_client_restrictions" = "permit_sasl_authenticated,reject";
          "smtpd_sasl_type" = "dovecot";
          "smtpd_sasl_path" = "private/auth";
        };
    
        sslCert = "/var/lib/acme/mail.nix.lt/fullchain.pem";
        sslKey = "/var/lib/acme/mail.nix.lt/key.pem";
        config = {
          smtpd_tls_auth_only = true;
          message_size_limit = "100480000";
          mailbox_size_limit = "1004800000";
          virtual_mailbox_domains = [ "nix.lt" ];
          virtual_transport = "lmtp:unix:private/lmtp-dovecot";

          smtpd_sasl_auth_enable = true;
          smtpd_sasl_security_options = "noanonymous";
          broken_sasl_auth_clients = true;
          # Add some security
          smtpd_recipient_restrictions = [
            "reject_unknown_sender_domain"    # prevents spam
            "reject_unknown_recipient_domain" # prevents spam
            "reject_unauth_pipelining"        # prevent bulk mail spam
            "permit_sasl_authenticated"
            "permit_mynetworks"
            "reject_unauth_destination"
            "check_policy_service inet:localhost:12340" # quota
            "check_policy_service unix:/var/run/postgrey.sock" # postgrey
          ];
          smtpd_milters = [ "unix:/run/opendkim/opendkim.sock" ];
          non_smtpd_milters = [ "unix:/run/opendkim/opendkim.sock" ];
        };
      };


###### Things done
- [x] Tested in a live deployment for the domain `lastlog.de`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27276
base-commit: 45f58142e0c460d5919da156beb5309a74b9f3a7
