From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: flag to indicate 32bit emulation support
Date: Mon, 07 Jan 2019 03:57:01 +0000
Message-ID: <53511.rc245544800@nixpkgs.nixlore.dev>
In-Reply-To: <53511.patch.6eea9ac8683a@nixpkgs.nixlore.dev>
References: <53511@nixpkgs.nixlore.dev> <53511.patch.6eea9ac8683a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53511#discussion_r245544800
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14825,6 +14825,7 @@ in
>  
>    # Hardened linux
>    hardenedLinuxPackagesFor = kernel: linuxPackagesFor (kernel.override {
> +    features.ia32Emulation = false;

I think we should keep the original naming of ```IA32_EMULATION``` to reduce need for additional documentation. Ideally we could just look directly. This is partially done in #42838.
