From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: 0.26.1 -> 0.27.0
Date: Thu, 20 Jun 2019 13:36:16 +0000
Message-ID: <63532.rc295808738@nixpkgs.nixlore.dev>
In-Reply-To: <63532.rc295775802@nixpkgs.nixlore.dev>
References: <63532@nixpkgs.nixlore.dev> <63532.rc295775802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63532#discussion_r295808738
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -323,12 +360,20 @@ stdenv.mkDerivation rec {
> [...]
>      '';
>      in lib.optionalString stdenv.hostPlatform.isDarwin darwinPatches
>       + genericPatches;
>  
>    buildInputs = [
>      buildJdk
> +    python3 # bazel build requires python3. However we still use python2 for most of the other tasks
> +            # This will have to be refactored later.

@Profpatsch switching to `python3` here leads to build failures in a few projects I tried, including `rules_haskell`. Sure they can be fixed (later), but I wanted to keep the reduce the changes in this PR to the bare minimal to quickly fix the bazel in nixpkgs.
