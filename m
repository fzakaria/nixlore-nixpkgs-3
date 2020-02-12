From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] r128gain: 0.9.3 -> 1.0.1
Date: Wed, 12 Feb 2020 15:06:26 +0000
Message-ID: <79924.rc378309297@nixpkgs.nixlore.dev>
In-Reply-To: <79924.patch.1d56f9665c4a@nixpkgs.nixlore.dev>
References: <79924@nixpkgs.nixlore.dev> <79924.patch.1d56f9665c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79924#discussion_r378309297
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-python/default.nix b/pkgs/development/python-modules/ffmpeg-python/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "kkroening";
> +    repo = "ffmpeg-python";
> +    rev = version;
> +    sha256 = "0mmydmfz3yiclbgi4lqrv9fh2nalafg4bkm92y2qi50mwqgffk8f";
> +  };
> +
> +  buildInputs = [ pytestrunner ];
> +  propagatedBuildInputs = [ ffmpeg future ];

looks likes this shells out to ffmpeg, for this to work as intended, you'll need to patch the call sights so that it resolves to nix-store paths:

example call: https://github.com/kkroening/ffmpeg-python/blob/4cb7d26f55208b01b123f07b13108bf4143794e2/ffmpeg/_run.py#L292
example commit with patching: https://github.com/NixOS/nixpkgs/pull/64551/commits/06960ac6a7b58af84aeccd208b663443b39a6600
