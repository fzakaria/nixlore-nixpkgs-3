From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: init 100500363
Date: Thu, 21 Mar 2019 23:50:23 +0000
Message-ID: <51308.rc267998250@nixpkgs.nixlore.dev>
In-Reply-To: <51308.patch.ed65077d3b9c@nixpkgs.nixlore.dev>
References: <51308@nixpkgs.nixlore.dev> <51308.patch.ed65077d3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51308#discussion_r267998250
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  version = "100500363";
> +
> +  src = fetchurl {
> +    url = "http://download.roonlabs.com/updates/stable/RoonServer_linuxx64_${version}.tar.bz2";
> +    sha256 = "1pdlglhmsm0l4k6g4l97ckw596ckw8nnxii60j1xg994kdiikz3s";
> +  };
> +
> +  propagatedBuildInputs = [ alsaLib alsaUtils cifs_utils ffmpeg libav mono ];

Pretty sure you can just remove this line
