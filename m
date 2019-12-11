From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 6.0.12 -> 6.0.14
Date: Wed, 11 Dec 2019 22:26:48 +0000
Message-ID: <74260.rc356868958@nixpkgs.nixlore.dev>
In-Reply-To: <74260.rc356777541@nixpkgs.nixlore.dev>
References: <74260@nixpkgs.nixlore.dev> <74260.rc356777541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74260#discussion_r356868958
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -92,9 +92,9 @@ in stdenv.mkDerivation {
> [...]
>    ++ [
>      ./qtx11extras.patch
> -    # Kernel 5.3 fix, should be fixed with VirtualBox 6.0.14
> -    # https://www.virtualbox.org/ticket/18911
> -    ./kernel-5.3-fix.patch
> +    # Kernel 5.4 fix, should be fixed with next upstream release
> +    # https://www.virtualbox.org/ticket/18945
> +    ./kernel-5.4-fix.patch

> You could literally copy the `fetchpatch` statements from #75463.

I could not find the patch URLs before on the virtualbox site. Using the URLs from #75463 is working great.

> I never got the build completely through with the patches in that PR so unfortunately it wouldn't be sufficient to copy that PR.

There is a third cahngeset which was missing in your PR. Adding https://www.virtualbox.org/changeset/81649/vbox builds fine.

> But perhaps it would work with copying them to the guest-additions package as well?

It's not so easy to use fetchpatch for the guest additions. Only some of the changes are needed and they are in multiple sub folders. I'm looking for a solution to reuse the upstream patches.
