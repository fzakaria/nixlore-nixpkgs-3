From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added libvmaf + support for it in ffmpeg-full
Date: Tue, 15 Oct 2019 05:29:58 +0000
Message-ID: <70797.rc334757850@nixpkgs.nixlore.dev>
In-Reply-To: <70797.patch.420f0adca532@nixpkgs.nixlore.dev>
References: <70797@nixpkgs.nixlore.dev> <70797.patch.420f0adca532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70797#discussion_r334757850
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  outputs = [ "out" "dev" ];
> +  doCheck = true;
> +
> +  makeFlags = [ "INSTALL_PREFIX=${placeholder "out"}" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/Netflix/vmaf";
> +    description = "Perceptual video quality assessment based on multi-method fusion (VMAF).";

description [should not include a period at the end](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes):
```suggestion
    description = "Perceptual video quality assessment based on multi-method fusion (VMAF)";
```
