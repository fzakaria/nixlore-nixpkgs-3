From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 18:42:03 +0000
Message-ID: <42060.rc197900892@nixpkgs.nixlore.dev>
In-Reply-To: <42060.patch.2827a4f75aee@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.patch.2827a4f75aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r197900892
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12,25 +12,8 @@ with pkgs;
> [...]
>  {
>  
> -  # Allow callPackage to fill in the pkgs argument
>    inherit pkgs;
>  
> -
> -  # Override system. This is useful to build i686 packages on x86_64-linux.
> -  forceSystem = system: kernel: nixpkgsFun {

@matthewbauer I think all `nixpkgsFun` uses from `all-packages.nix` can be removed with this.
