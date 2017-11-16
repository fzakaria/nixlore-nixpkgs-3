From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: disable gce as a dependency by default (fixes #31369)
Date: Thu, 16 Nov 2017 13:58:20 +0000
Message-ID: <31709.rc151419249@nixpkgs.nixlore.dev>
In-Reply-To: <31709.rc151225405@nixpkgs.nixlore.dev>
References: <31709@nixpkgs.nixlore.dev> <31709.rc151225405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31709#discussion_r151419249
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -1,23 +1,33 @@
> [...]
> +  python, cffi, cryptography, pyopenssl, crcmod, google-compute-engine,
> +  forGceInstance ? false }:
>  
> -# other systems not supported yet
>  let
> -  pythonInputs = [ cffi cryptography pyopenssl crcmod google-compute-engine ];
> +  gcePackages = if forGceInstance then [ google-compute-engine ] else [];
> +  pythonInputs = [ cffi cryptography pyopenssl crcmod ] ++ gcePackages;

@abbradar If one puts overriden `google-cloud-sdk` in `systemPackages` it won't change the fact that all packages using `google-cloud-sdk` (e.g. TensorFlow) will use the default version (without gce).

An overlay for GCE would override the default version of `google-cloud-sdk` and this is exactly why I added it. The packages built against `pkgs` with this overlay (e.g. on a default NixOS GCE image) would then use gce-enabled `google-cloud-sdk`. The problem is that all packages that use `google-cloud-sdk` need to be built with two different versions of it if one want the binary cache to be available both on usual and GCE installations.
