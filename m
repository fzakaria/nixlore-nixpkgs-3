From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Tue, 27 Sep 2016 14:27:12 +0000
Message-ID: <18837.rc80704884@nixpkgs.nixlore.dev>
In-Reply-To: <18837.rc80360303@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.rc80360303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80704884
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpointmatcher/default.nix b/pkgs/development/libraries/libpointmatcher/default.nix
> @@ -0,0 +1,41 @@
> +{stdenv, fetchFromGitHub, cmake, eigen, boost, libnabo}:
> +
> +let inherit (stdenv.lib) getVersion versionAtLeast; in
> +
> +assert versionAtLeast (getVersion eigen) "3";

Something like that, or in the top-level package set do

```
myPackage = callPackage { foo = foo_21; }
```

Checking version strings is appropriate some times, but ought to be used sparingly.
