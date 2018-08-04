From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 15:41:51 +0000
Message-ID: <44459.rc207711888@nixpkgs.nixlore.dev>
In-Reply-To: <44459.rc207711147@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev> <44459.rc207711147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#discussion_r207711888
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/b2sum/default.nix b/pkgs/tools/security/b2sum/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "20160619";
> +  name = "b2sum-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/BLAKE2/BLAKE2/archive/${version}.tar.gz";
> +    sha256 = "0csnlp6kwlyla5s4r6bsrx2jgcwrm9qzisnvfdhmqsz5r8y87b6b";
> +  };
> +  postUnpack = "sourceRoot=$sourceRoot/b2sum";

Um, I’m not sure it would work this way, because the source root is `<whatever the dir in the archive is called>/b2sum`
