From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rappel: init at unstable-2019-07-08
Date: Sat, 07 Sep 2019 19:54:38 +0000
Message-ID: <68282.rc321981519@nixpkgs.nixlore.dev>
In-Reply-To: <68282.patch.77783268da5d@nixpkgs.nixlore.dev>
References: <68282@nixpkgs.nixlore.dev> <68282.patch.77783268da5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68282#discussion_r321981519
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/rappel/default.nix b/pkgs/development/misc/rappel/default.nix
> @@ -0,0 +1,34 @@
> +{ clang
> +, fetchFromGitHub
> +, libedit
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "rappel";

`name` should include a version, you can replace this with e.g.

```
  pname = "rappel";
  version = "unstable-2019-07-08";
```

which will set `name` to `${pname}-${version}`.
