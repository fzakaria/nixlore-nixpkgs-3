From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: 0.26.1 -> 0.27.0
Date: Thu, 20 Jun 2019 12:11:50 +0000
Message-ID: <63532.rc295775802@nixpkgs.nixlore.dev>
In-Reply-To: <63532.patch.d086d4595214@nixpkgs.nixlore.dev>
References: <63532@nixpkgs.nixlore.dev> <63532.patch.d086d4595214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63532#discussion_r295775802
X-GitHub-Login: Profpatsch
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

What are “most other tasks” here? Bazel itself doesn’t need any python2 anymore.

If you still need `python2` for your project, it’s probably better to have a special flag in the derivation, which can switch the bazel build to python2.
