From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: disable gce as a dependency by default (fixes #31369)
Date: Wed, 15 Nov 2017 20:02:47 +0000
Message-ID: <31709.rc151236870@nixpkgs.nixlore.dev>
In-Reply-To: <31709.rc151225405@nixpkgs.nixlore.dev>
References: <31709@nixpkgs.nixlore.dev> <31709.rc151225405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31709#discussion_r151236870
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

I reiterate that the package `google-compute-engine` (coming from [compute-image-packages](https://github.com/GoogleCloudPlatform/compute-image-packages) repo) is only meant for GCE guests. Installing it everywhere just in case seems too much to me.
