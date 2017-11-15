From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: disable gce as a dependency by default (fixes #31369)
Date: Wed, 15 Nov 2017 21:15:41 +0000
Message-ID: <31709.rc151253612@nixpkgs.nixlore.dev>
In-Reply-To: <31709.rc151225405@nixpkgs.nixlore.dev>
References: <31709@nixpkgs.nixlore.dev> <31709.rc151225405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31709#discussion_r151253612
X-GitHub-Login: zimbatm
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

In that case let's make two top-level packages, `google-cloud-sdk` and `google-cloud-sdk-gce`. Changing the overlay of the GCE image profile seems a bit too much.
