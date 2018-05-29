From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Bazel buildtools
Date: Tue, 29 May 2018 19:17:22 +0000
Message-ID: <41194.rc191542033@nixpkgs.nixlore.dev>
In-Reply-To: <41194@nixpkgs.nixlore.dev>
References: <41194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41194#discussion_r191542033
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/buildozer/default.nix b/pkgs/development/tools/build-managers/bazel/buildozer/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  subPackages = [ "buildozer" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "bazelbuild";
> +    repo = "buildtools";
> +    rev = "${version}";
> +    sha256 = "18q1z138545kh4s5k0jcqwhpzc1w7il4x00l7yzv9wq8bg1vn1rv";
> +  };

You can reuse the source here: 

```
inherit (buildifier) src;
```
