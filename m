From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] robustirc-bridge: init at 1.8
Date: Mon, 06 Apr 2020 11:38:15 +0000
Message-ID: <83780.rc404023799@nixpkgs.nixlore.dev>
In-Reply-To: <83780.patch.2bd6f0744fe7@nixpkgs.nixlore.dev>
References: <83780@nixpkgs.nixlore.dev> <83780.patch.2bd6f0744fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83780#discussion_r404023799
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/robustirc-bridge/default.nix b/pkgs/servers/irc/robustirc-bridge/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "12jzil97147f978shdgm6whz7699db0shh0c1fzgrjh512dw502c";
> +  };
> +
> +  modSha256 = "0f93w3f1c23qkxx67kgqc0r3g2nkw1ngxx4rx946mv91h23vq596";
> +
> +  postInstall = ''
> +    install -D $src/robustirc-bridge.1 $out/share/man/man1/robustirc-bridge.1

I just came across a [Discourse post](https://discourse.nixos.org/t/odd-uses-of-src-in-packages/6526/) suggesting that it should be better to avoid using `$src` directly like that. Could you test if you can access this file without `$src`? My guess is that this should work as well:

```suggestion
    install -D robustirc-bridge.1 $out/share/man/man1/robustirc-bridge.1
```
