From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-heatmap: init at v8; incl. python.pkgs.btrfs
Date: Fri, 03 Jul 2020 21:16:12 +0000
Message-ID: <86861.rc449705225@nixpkgs.nixlore.dev>
In-Reply-To: <86861.patch.e3a752dfabb4@nixpkgs.nixlore.dev>
References: <86861@nixpkgs.nixlore.dev> <86861.patch.e3a752dfabb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86861#discussion_r449705225
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-heatmap/default.nix b/pkgs/tools/filesystems/btrfs-heatmap/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "btrfs-heatmap";
> +  # -1 because the debian branch has the man page
> +  version = "8-1";
> +
> +  src = fetchFromGitHub {
> +    owner = "knorrie";
> +    repo = "btrfs-heatmap";
> +    rev = "debian/8-1_bpo9+1";

Hardcoding the debian rev is a bit unfortunate. Its easy to miss when updating `version` and breaks automatic updates. Please
- create an upstream issue asking if the manpages could be included in the regular releases and link to it in a comment
- use `${version}` in the `rev` so  that it will at least fail loudly when someone changes `version`.
