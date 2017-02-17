From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 2.0.0
Date: Fri, 17 Feb 2017 11:56:39 +0000
Message-ID: <22897.rc101742391@nixpkgs.nixlore.dev>
In-Reply-To: <22897.patch.f40b96137844@nixpkgs.nixlore.dev>
References: <22897@nixpkgs.nixlore.dev> <22897.patch.f40b96137844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22897#discussion_r101742391
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/2.0.0.nix b/pkgs/servers/http/couchdb/2.0.0.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://apache/couchdb/source/${version}/apache-${name}.tar.gz";
> +    sha256 = "1jkfx6g9anrgmkhrkcn50axcamragranwsciw1rhmi86rglkrbyc";
> +  };
> +
> +  buildInputs = [ erlang icu openssl spidermonkey ];
> +
> +  phases = ["unpackPhase" "patchPhase" "configurePhase" "buildPhase" "installPhase"];

You don't need to specify the phases. Why isn't `fixupPhase` being run?
