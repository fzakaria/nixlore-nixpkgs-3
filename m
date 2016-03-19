From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl doesn't work in nix-shell because of $SSL_CERT_FILE=/no-cert-file.crt default
Date: Sat, 19 Mar 2016 20:27:03 +0000
Message-ID: <13744.c198779626@nixpkgs.nixlore.dev>
In-Reply-To: <13744@nixpkgs.nixlore.dev>
References: <13744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13744#issuecomment-198779626
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we could do something, like don't set `$SSL_CERT_FILE` when there's a `$IN_NIX_SHELL` (which wouldn't exactly do the right thing either, because it also triggers in `nix-shell --pure`). 

I've now set

```
environment.variables."SSL_CERT_FILE" = "/etc/ssl/certs/ca-bundle.crt";
```

in `configuration.nix` and that works quite well for me.
Maybe we should set something like that in default nixos.
