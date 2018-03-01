From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: init at 2.0.0
Date: Thu, 01 Mar 2018 21:19:10 +0000
Message-ID: <36152.rc171696683@nixpkgs.nixlore.dev>
In-Reply-To: <36152.rc171492517@nixpkgs.nixlore.dev>
References: <36152@nixpkgs.nixlore.dev> <36152.rc171492517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36152#discussion_r171696683
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/infiniband-diags/default.nix b/pkgs/tools/networking/infiniband-diags/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linux-rdma";
> +    repo = "infiniband-diags";
> +    rev = version;
> +    sha256 = "06x8yy3ly1vzraznc9r8pfsal9mjavxzhgrla3q2493j5jz0sx76";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake libtool pkgconfig ];

Sorry, I missed it. buildInputs is the right place.
