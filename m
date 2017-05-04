From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: init at 1.4.0
Date: Thu, 04 May 2017 16:54:50 +0000
Message-ID: <25296.rc114832509@nixpkgs.nixlore.dev>
In-Reply-To: <25296.rc114828226@nixpkgs.nixlore.dev>
References: <25296@nixpkgs.nixlore.dev> <25296.rc114828226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25296#discussion_r114832509
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/watson/default.nix b/pkgs/applications/office/watson/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit version pname;
> +    sha256 = "1py0g4990jmvq0dn7jasda7f10kzr41bix46hnbyc1rshjzc17hq";
> +  };
> +
> +  # uses tox, test invocation fails
> +  doCheck = false;
> +  #checkPhase = ''
> +  #  tox $out

> I'd like to avoid that kind of work.

We all like to avoid work but that's what it takes to get a package in Nixpkgs.

Check what is inside the `tox.ini`. Likely you can just run `py.test`.
