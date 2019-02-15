From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 15 Feb 2019 10:18:14 +0000
Message-ID: <55812.rc257177256@nixpkgs.nixlore.dev>
In-Reply-To: <55812.rc257166178@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev> <55812.rc257166178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#discussion_r257177256
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/manylinux1.nix b/pkgs/development/interpreters/python/manylinux1.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  package = stdenv.mkDerivation {
> +    name = "manylinux1_libs";
> +
> +    unpackPhase = "true";
> +
> +    buildInputs = libs;
> +    propagatedBuildInputs = libs;

These libraries are runtime dependencies, they may be dynamically linked when you `import X` in Python
