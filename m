From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: various cross fixes in preparation for darwin->linux
Date: Tue, 18 Sep 2018 20:16:53 +0000
Message-ID: <46857.rc218578970@nixpkgs.nixlore.dev>
In-Reply-To: <46857.rc218575555@nixpkgs.nixlore.dev>
References: <46857@nixpkgs.nixlore.dev> <46857.rc218575555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46857#discussion_r218578970
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -176,7 +174,7 @@ rec {
>          // {
>            # A hack to make `nix-env -qa` and `nix search` ignore broken packages.
>            # TODO(@oxij): remove this assert when something like NixOS/nix#1771 gets merged into nix.
> -          name = assert validity.handled; name + lib.optionalString
> +          name = assert (validity.handled && separateDebugInfo -> stdenv.hostPlatform.isLinux); name + lib.optionalString

But then I'm still changing the interface? Also asking for `separateDebugInfo` and not getting it could be confusing, and finally re-tightening the interface after its so loosened is a breaking change.
