From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL_CERT_FILE should be in systemd.globalEnvironment (See #8247 instead)
Date: Fri, 26 Jun 2015 10:14:37 +0000
Message-ID: <8486.c115628516@nixpkgs.nixlore.dev>
In-Reply-To: <8486@nixpkgs.nixlore.dev>
References: <8486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8486#issuecomment-115628516
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    Any change to a global dependency will cause all services to be restarted by switch-to-configuration. And most services don't actually use SSL_CERT_FILE.
> 
>    For reproducibility, implicit dependencies should be minimized, so global dependencies should be used sparingly.

In this particular case, the value of SSL_CERT_FILE is not supposed to change. It is a static path, independent of the cacert & co derivations. Therefore not a real dependency.
Just like TZDIR; both are just strings.

I stumbled into this problem when trying to write a systemd service+timer for urlwatch (python2), and could not understand why certificate validation failed in the service while it worked perfectly from the shell.

This is indeed a problem with SSL_CERT_FILE and how packages find certificates.
Current uses of SSL_CERT_FILE in services environment fix the problem python has finding certificates, other tools seem not to require SSL_CERT_FILE.

Bottom line:  We better first take a decision about cacert and SSL_CERT_FILE (secure enough, etc...) and then come back to this issue later.
What do you think ?
