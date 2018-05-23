From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Wed, 23 May 2018 13:47:12 +0000
Message-ID: <40990.rc190252174@nixpkgs.nixlore.dev>
In-Reply-To: <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r190252174
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -1,7 +1,9 @@
> -{ stdenv, lib, fetchurl, jdk, zip, unzip, bash, writeScriptBin, coreutils, makeWrapper, which, python
> +{ stdenv, lib, fetchurl, jdk, zip, unzip, bash, writeCBin, coreutils, makeWrapper, which, python
>  # Always assume all markers valid (don't redownload dependencies).
>  # Also, don't clean up environment variables.
>  , enableNixHacks ? false
> +# Apple dependencies
> +, libcxx, CoreFoundation, CoreServices, Foundation

We want the current version of `CoreFoundation` even though we have 10.10 `CoreFoundation` already because Bazel uses `CFURL` APIs that only exist in the newer versions:
https://github.com/bazelbuild/bazel/blob/8d782751aa34a1fbb8c3ad38047bb7de2baf1bdb/src/main/cpp/blaze_util_darwin.cc#L106
https://developer.apple.com/documentation/corefoundation/1542764-cfurlcopyresourcepropertyforkey
