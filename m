From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: disable gce as a dependency by default (fixes #31369)
Date: Thu, 16 Nov 2017 12:27:34 +0000
Message-ID: <31709.rc151399599@nixpkgs.nixlore.dev>
In-Reply-To: <31709.rc151225405@nixpkgs.nixlore.dev>
References: <31709@nixpkgs.nixlore.dev> <31709.rc151225405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31709#discussion_r151399599
X-GitHub-Login: abbradar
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

Can't we just add `(google-cloud-sdk.override { gceClient = true; }` into `environment.systemPackages`? I think that covers most of SDK usage without much complexity, and we can skip adding an additional package too (don't have a strong opinion here).

There are also potential users of SDK as a library like TensorFlow -- I think it supports transparently using Google Cloud Storage when it can find both `google-cloud-sdk` and `google-cloud-engine` but I didn't try that; let's leave this usecase be for a time.
