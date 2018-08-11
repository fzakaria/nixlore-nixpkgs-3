From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Criterion package
Date: Sat, 11 Aug 2018 18:31:44 +0000
Message-ID: <44911.rc209434311@nixpkgs.nixlore.dev>
In-Reply-To: <44911.patch.b2628f279465@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev> <44911.patch.b2628f279465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911#discussion_r209434311
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "Criterion";
> +    rev = "9b70365825aced7333d7867bb5c64c63919ce510";
> +    sha256 = "1i1ccgrnsq8ka5a0hfipd48baya138m2v411myg6jqkhwknplzz9";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ cmake dyncall boxfort csptr nanomsg libgit2 ];

`cmake` should be a `nativeBuildInput`
