From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 30 Dec 2017 04:48:41 +0000
Message-ID: <26805.rc159116832@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159116832
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,285 @@ genericBuild
> [...]
> +propagated-dep(h0, t0, A, B)
> +propagated-dep(h1, t1, B, C)
> +h0 + h1 in {-1, 0, 1}
> +h0 + t1 in {-1, 0, 1}
> +-------------------------------------- Transitive property
> +propagated-dep(mapOffset(h0, t0, h1),
> +               mapOffset(h0, t0, t1),
> +               A, C)</programlisting>

Is there precendent for using judgment notation in nix documentation? If not perhaps some background discussion is in order. If so then hopefully there is some friendly introduction that we can cite.
