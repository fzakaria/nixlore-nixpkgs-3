From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets.externalPlugins.check: init at 0.12.0
Date: Sun, 15 Dec 2019 05:20:26 +0000
Message-ID: <75136.rc357954290@nixpkgs.nixlore.dev>
In-Reply-To: <75136.rc357953584@nixpkgs.nixlore.dev>
References: <75136@nixpkgs.nixlore.dev> <75136.rc357953584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75136#discussion_r357954290
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/check-plugin.nix b/pkgs/tools/audio/beets/check-plugin.nix
> @@ -0,0 +1,32 @@
> [...]
> +  checkInputs = [ pythonPackages.nose flac liboggz mp3val ];
> +  propagatedBuildInputs = [ flac liboggz mp3val ];
> +
> +  # patch out broken tests
> +  patches = [ ./beet-check-tests.patch ];
> +
> +  prePatch =''
> +    sed -i "/futures/d" setup.py

Only needed for Python2, but I only intend on supporting Python3.
