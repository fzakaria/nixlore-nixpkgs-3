From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstrace: init at 0.4.3.2
Date: Mon, 04 Nov 2019 06:15:52 +0000
Message-ID: <72747.rc341912046@nixpkgs.nixlore.dev>
In-Reply-To: <72747.patch.7c723450a186@nixpkgs.nixlore.dev>
References: <72747@nixpkgs.nixlore.dev> <72747.patch.7c723450a186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72747#discussion_r341912046
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nfstrace/default.nix b/pkgs/tools/networking/nfstrace/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "epam";
> +    repo = "nfstrace";
> +    rev = "${version}";
> +    sha256 = "sha256:1djsyn7i3xp969rnmsdaf5vwjiik9wylxxrc5nm7by00i76c1vsg";
> +  };
> +
> +  buildInputs = [ cmake libpcap ];

`cmake` should be a `nativeBuildInput`, please add `nativeBuildInputs = [ cmake ];` before this line and remove `cmake` from `buildInputs`.
