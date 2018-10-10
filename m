From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: init at 2.7.9
Date: Wed, 10 Oct 2018 14:47:03 +0000
Message-ID: <47893.rc224108840@nixpkgs.nixlore.dev>
In-Reply-To: <47893.patch.7472c5477a7f@nixpkgs.nixlore.dev>
References: <47893@nixpkgs.nixlore.dev> <47893.patch.7472c5477a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47893#discussion_r224108840
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/luigi/default.nix b/pkgs/applications/networking/cluster/luigi/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "035w8gqql36zlan0xjrzz9j4lh9hs0qrsgnbyw07qs7lnkvbdv9x";
> +  };
> +
> +  # Relax version constraint
> +  patchPhase = ''

postPatch so we can still pass in patches
