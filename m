From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] robustirc-bridge: init at 1.8
Date: Tue, 07 Apr 2020 10:50:23 +0000
Message-ID: <83780.rc404715946@nixpkgs.nixlore.dev>
In-Reply-To: <83780.rc404023799@nixpkgs.nixlore.dev>
References: <83780@nixpkgs.nixlore.dev> <83780.rc404023799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83780#discussion_r404715946
X-GitHub-Login: hax404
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

It works without $src. Thank you.
