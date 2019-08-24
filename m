From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 14:52:17 +0000
Message-ID: <67357.rc317362684@nixpkgs.nixlore.dev>
In-Reply-To: <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317362684
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "f4exb";
> +      repo = "serialdv";
> +      rev = "d5830fae715f4acffa2acec33539c3a11c17a1c9";
> +      sha256 = "0swalyp8cbs7if6gxbcl7wf83ml8ch3k7ww4hws89rzpjvf070fr";
> +    };
> +    nativeBuildInputs = [ cmake ];
> +  };

Why not add all of these dependencies in separate PRs and as separate packages? It'll probably easier for everyone to review these and it'll be easier for you to package sdrangel.
