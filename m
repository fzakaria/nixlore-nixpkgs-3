From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dovecot requires ssl_dh
Date: Wed, 06 Jun 2018 20:09:56 +0000
Message-ID: <41601.c395197570@nixpkgs.nixlore.dev>
In-Reply-To: <41601@nixpkgs.nixlore.dev>
References: <41601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41601#issuecomment-395197570
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a fix on master (not yet on 18.03). Combining the service from master with 18.03 I got the following working configuration:

~~~
  services.dovecot2 = {
    enable = true;
    enableImap = true;
    enablePop3 = false;
    enableLmtp = false;
    mailLocation = "maildir:~/Mail:LAYOUT=fs";
    sslServerCert = "/var/lib/acme/domain/fullchain.pem";
    sslServerKey = "/var/lib/acme/domain/key.pem";
    extraConfig = ''
      # Since v2.3 this has become a mandatory parameter.
      ssl_dh = <${config.security.dhparams.path}/dovecot2.pem
    '';
  };
~~~
