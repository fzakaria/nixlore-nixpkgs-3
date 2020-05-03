From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flash: init at 0.8.0
Date: Sun, 03 May 2020 12:05:22 +0000
Message-ID: <86221.rc419093956@nixpkgs.nixlore.dev>
In-Reply-To: <86221.patch.943b7425848c@nixpkgs.nixlore.dev>
References: <86221@nixpkgs.nixlore.dev> <86221.patch.943b7425848c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86221#discussion_r419093956
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-flash/default.nix b/pkgs/development/tools/rust/cargo-flash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoSha256 = "0fpcglng00vfx5643y2dcjik29vl2rz9vv8dx67gnpbkdrhpfxcx";
> +
> +  nativeBuildInputs = [ pkg-config rustfmt ];
> +  buildInputs = [ libusb1.dev ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A cargo subcommand to flash ELF binaries onto ARM chips";
> +    homepage = "https://github.com/probe-rs/" + pname;

A copy-pastable URL is probably better:
```suggestion
    homepage = "https://github.com/probe-rs/cargo-flash";
```
