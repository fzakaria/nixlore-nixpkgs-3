From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools-wrapper, cc-wrapper: infer propagateDoc automatically
Date: Thu, 06 Sep 2018 11:29:06 +0000
Message-ID: <46119.rc215590768@nixpkgs.nixlore.dev>
In-Reply-To: <46119.patch.6805be702d69@nixpkgs.nixlore.dev>
References: <46119@nixpkgs.nixlore.dev> <46119.patch.6805be702d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46119#discussion_r215590768
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7311,6 +7311,7 @@ with pkgs;
>      } @ extraArgs:
>        callPackage ../build-support/cc-wrapper (let self = {
>      nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
> +    propagateDoc = !(stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false);

I bet we could simplify this, but yeah looks good for now.
