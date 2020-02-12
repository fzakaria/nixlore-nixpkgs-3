From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] r128gain: 0.9.3 -> 1.0.1
Date: Wed, 12 Feb 2020 18:31:20 +0000
Message-ID: <79924.rc378434788@nixpkgs.nixlore.dev>
In-Reply-To: <79924.rc378309297@nixpkgs.nixlore.dev>
References: <79924@nixpkgs.nixlore.dev> <79924.rc378309297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79924#discussion_r378434788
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

it's technically not needed. Nix will know through the patches that the ffmpeg closure will need to be included. "contextual strings" is the nix teerm
