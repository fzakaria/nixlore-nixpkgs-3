From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove usage of isNull
Date: Mon, 29 Apr 2019 11:36:41 +0000
Message-ID: <60406.rc279327245@nixpkgs.nixlore.dev>
In-Reply-To: <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
References: <60406@nixpkgs.nixlore.dev> <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60406#discussion_r279327245
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -384,8 +384,8 @@ in
>        { assertion = intersectLists cfg.protocols [ "pop3" "imap" ] != [];
>          message = "dovecot needs at least one of the IMAP or POP3 listeners enabled";
>        }
> -      { assertion = isNull cfg.sslServerCert == isNull cfg.sslServerKey
> -          && (!(isNull cfg.sslCACert) -> !(isNull cfg.sslServerCert || isNull cfg.sslServerKey));
> +      { assertion = (cfg.sslServerCert == null ) == (cfg.sslServerKey == null )
> +          && ((cfg.sslCACert != null) -> !((cfg.sslServerCert == null) || (cfg.sslServerKey == null)));

```suggestion
          && (cfg.sslCACert != null -> !(cfg.sslServerCert == null || cfg.sslServerKey == null));
```
