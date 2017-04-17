From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2pgsql: init at 0.92.1-unstable
Date: Mon, 17 Apr 2017 20:05:30 +0000
Message-ID: <24972.rc111809786@nixpkgs.nixlore.dev>
In-Reply-To: <24972.patch.228f33b21d21@nixpkgs.nixlore.dev>
References: <24972@nixpkgs.nixlore.dev> <24972.patch.228f33b21d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24972#discussion_r111809786
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/osm2pgsql/default.nix b/pkgs/tools/misc/osm2pgsql/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "1v6s863zsv9p2mni35gfamawj0xr2cv2p8a31z7sijf8m6fn0vpy";
> +  };
> +  nativeBuildInputs = [cmake];
> +  buildInputs = [expat proj bzip2 zlib boost postgresql lua];
> +
> +  meta = {
> +    description = "OpenStreetMap data to PostgreSQL converter";
> +    version = "0.92.1";

Why do you report different version in `meta` w.r.t. `name`?
