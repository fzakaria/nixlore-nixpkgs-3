From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sun, 02 Jul 2017 10:13:18 +0000
Message-ID: <27006.rc125179108@nixpkgs.nixlore.dev>
In-Reply-To: <27006.rc125178551@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.rc125178551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125179108
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/gui.nix b/pkgs/applications/science/programming/scyther/gui.nix
> @@ -0,0 +1,43 @@
> [...]
> +    graphviz
> +  ];
> +
> +  format = "other";
> +
> +  phases = [ "unpackPhase" "patchPhase" "installPhase" "fixupPhase" "testPhase" ];
> +
> +  patchPhase = ''

I'll fix that

And my reply to your comment about joining the outputs (can't reply to that for some reason): it separates stuff nicely I think, since the source needs to be shared by both parts and the gui depends on the cli with this setup one can only install the cli if desired. I'll think about it once more but I believe it's the cleanest like this. One other solution would be to just use 2 top-level packaged as you did before
