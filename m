From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxlinuxprintutil: init at 1.1.1-1
Date: Mon, 22 Jul 2019 08:15:59 +0000
Message-ID: <65250.rc305721864@nixpkgs.nixlore.dev>
In-Reply-To: <65250@nixpkgs.nixlore.dev>
References: <65250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65250#discussion_r305721864
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix b/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mv usr/bin $out
> +    mv usr/lib $out
> +
> +    wrapProgram $out/bin/fxlputil --prefix PATH : ${lib.makeBinPath [ tcl tk ]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "optional configuration tool for fxlinuxprint";

```suggestion
    description = "Optional configuration tool for fxlinuxprint";
```
