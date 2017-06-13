From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: init at unstable-2019-05-07
Date: Tue, 13 Jun 2017 12:02:51 +0000
Message-ID: <26537.rc121656152@nixpkgs.nixlore.dev>
In-Reply-To: <26537.patch.8f60b7c905c2@nixpkgs.nixlore.dev>
References: <26537@nixpkgs.nixlore.dev> <26537.patch.8f60b7c905c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26537#discussion_r121656152
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lifelines/default.nix b/pkgs/applications/misc/lifelines/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "MarcNo";
> +    repo = "lifelines";
> +    rev = "61974641d9e2ca6ee808597d934b0f70eab69a56";
> +    sha256 = "1nqn395pljwdz3rbanqcakzs00svqk53xjazfp66rqzia7wdh0s5";
> +  };
> +
> +  buildInputs = [
> +    autoconf

`auto*` and `libtool` at least will be pulled in by `autoreconfHook`

`pkgconfig` and `bison` could probably be moved to `nativeBuildInputs` (as a rule of thumb, tools that only run during the build can go in native).
