From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Tue, 11 Oct 2016 23:23:19 +0000
Message-ID: <15095.rc82909908@nixpkgs.nixlore.dev>
In-Reply-To: <15095.rc82900554@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev> <15095.rc82900554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#discussion_r82909908
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11419,121 +11419,123 @@ in
>       for a specific kernel.  This function can then be called for
>       whatever kernel you're using. */
>  
> -  linuxPackagesFor = kernel: self: let callPackage = newScope self; in rec {
> +  linuxPackagesFor = kernel: lib.makeExtensible (self: {

I'm not opposed to that.
