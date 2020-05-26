From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc9332cdw: init at 1.1.3-0/1.1.4-0
Date: Tue, 26 May 2020 15:33:05 +0000
Message-ID: <88914.rc430505243@nixpkgs.nixlore.dev>
In-Reply-To: <88914.patch.71d26e490962@nixpkgs.nixlore.dev>
References: <88914@nixpkgs.nixlore.dev> <88914.patch.71d26e490962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88914#discussion_r430505243
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfc9332cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfc9332cdw/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    '';
> +
> +    meta = {
> +      description = "Brother ${lib.strings.toUpper model} CUPS wrapper driver";
> +      homepage = "http://www.brother.com";
> +      license = stdenv.lib.licenses.gpl2;
> +      platforms = [ "x86_64-linux" "i686-linux" ];
> +      maintainers = [ stdenv.lib.maintainers.felixsinger ];

```suggestion
      maintainers = with maintainers; [ felixsinger ];
```
