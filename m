From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kloak: init at v0.2
Date: Sun, 19 Jul 2020 08:06:00 +0000
Message-ID: <86824.rc456876560@nixpkgs.nixlore.dev>
In-Reply-To: <86824.patch.8e8010100a90@nixpkgs.nixlore.dev>
References: <86824@nixpkgs.nixlore.dev> <86824.patch.8e8010100a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86824#discussion_r456876560
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kloak/default.nix b/pkgs/os-specific/linux/kloak/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./kloak ./eventcap $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Keystroke-level online anonymization kernel: obfuscates typing behavior at the device level";
> +    longDescription = "Note that this requires loading the 'uinput' kernel module.";

I'm not sure that is an appropriate use of the longDescription field.
