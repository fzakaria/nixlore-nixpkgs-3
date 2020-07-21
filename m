From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kloak: init at v0.2
Date: Tue, 21 Jul 2020 09:27:18 +0000
Message-ID: <86824.rc457961620@nixpkgs.nixlore.dev>
In-Reply-To: <86824.rc456876560@nixpkgs.nixlore.dev>
References: <86824@nixpkgs.nixlore.dev> <86824.rc456876560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86824#discussion_r457961620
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

I neither have a strong opinion nor much experience and would like to defer to someone else.
