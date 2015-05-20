From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postfix
Date: Wed, 20 May 2015 21:54:26 +0000
Message-ID: <7915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7915
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# adding spamassassin to the postfix pipeline

in the postfix nix expression we have this hardcoded masterCf (see below).

in order to add a spamassassin pipeline one has to alter the nix expression, i would like to suggest that we make the masterCf a default value for a mkOption which can be changed from configuration.nix

what do you think?

<pre>
masterCf = ''
    # ==========================================================================
    # service type  private unpriv  chroot  wakeup  maxproc command + args
    #               (yes)   (yes)   (yes)   (never) (100)
    # ==========================================================================
    smtp      inet  n       -       n       -       -       smtpd
    #submission inet n       -       n       -       -       smtpd
    #  -o smtpd_tls_security_level=encrypt
    #  -o smtpd_sasl_auth_enable=yes
    #  -o smtpd_client_restrictions=permit_sasl_authenticated,reject
    #  -o milter_macro_daemon_name=ORIGINATING
...
</pre>

https://github.com/NixOS/nixpkgs/blob/release-14.12/nixos/modules/services/mail/postfix.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7915
