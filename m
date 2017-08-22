From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] et: init at 2017-03-04
Date: Tue, 22 Aug 2017 01:23:57 +0000
Message-ID: <28427.rc134366354@nixpkgs.nixlore.dev>
In-Reply-To: <28427.patch.0c54ccdd4f89@nixpkgs.nixlore.dev>
References: <28427@nixpkgs.nixlore.dev> <28427.patch.0c54ccdd4f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28427#discussion_r134366354
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/et/default.nix b/pkgs/applications/misc/et/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "geistesk";
> +    repo = "et";
> +    rev = "151e9b6bc0d2d4f45bda8ced740ee99d0f2012f6";
> +    sha256 = "1a1jdnzmal05k506bbvzlwsj2f3kql6l5xc1gdabm79y6vaf4r7s";
> +  };
> +
> +  buildInputs = [ pkgconfig libnotify gdk_pixbuf ];

`pkgconfig` should be in `nativeBuildInputs`.
