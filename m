From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fake uname implementation to the Linux stdenv (that returns hardcoded values)
Date: Wed, 26 Apr 2017 16:34:39 +0000
Message-ID: <25240.rc113501821@nixpkgs.nixlore.dev>
In-Reply-To: <25240.patch.6741306e830e@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev> <25240.patch.6741306e830e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240#discussion_r113501821
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fake-uname/default.nix b/pkgs/build-support/fake-uname/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, bash }:
> +
> +let unameTuple = [
> +    /* kernel-name */       "Linux"
> +    /* node-name */         "localhost"
> +    /* kernel-release */    "4.4.0-not-a-real-version"
> +    /* kernel-version */    "#1 SMP PREEMPT Thu Jan  1 00:00:01 GMT 1970"
> +    /* machine */           (builtins.head (lib.splitString "-" stdenv.system))

For the record, `hostPlatform.system` is probably a better way to get what you want. Makes which of the 3 platforms you want explicit, and during cross compilation the `stdenv.*` stuff incorrectly reflects the build platform.
