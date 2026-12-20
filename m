From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: sort the meson options, enable strictDeps
Date: Sun, 20 Dec 2026 16:10:27 +0000
Message-ID: <594846.rc4993826966@nixpkgs.nixlore.dev>
In-Reply-To: <594846.patch.afec03058dd3@nixpkgs.nixlore.dev>
References: <594846@nixpkgs.nixlore.dev> <594846.patch.afec03058dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594846#discussion_r4993826966
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220161027.VPoqkAxguNr2-17meJ5xGv_0LYBOkG_NGak7KE5dAN8@z>

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -193,7 +193,7 @@ assert withHomed -> withCryptsetup;
>  assert withHomed -> withPam;
>  assert withHomed -> withOpenSSL;
>  assert withFido2 -> withOpenSSL;
> -assert withSysupdate -> withOpenSSL;
> +assert withSysupdate -> (withOpenSSL && withImportd);

You can drop `withOpenSSL` as below you have `withImportd → withOpenSSL`.
