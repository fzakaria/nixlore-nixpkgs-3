From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Thu, 28 May 2020 18:34:32 +0000
Message-ID: <87383.rc432040345@nixpkgs.nixlore.dev>
In-Reply-To: <87383.rc431142963@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.rc431142963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r432040345
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dstask/default.nix b/pkgs/applications/misc/dstask/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  rev = "d687a0f9aec634a808cfa0df4aecb06ab4f57732";
> +
> +  src = fetchFromGitHub {
> +    owner = "naggie";
> +    repo = "dstask";
> +    rev = "${version}";
> +    sha256 = "16z5zlfj955pzsj0l58835slvpchdaq2vbyx2fjzi6y9xn1z2nd1";
> +  };

Regarding the `repo = pname` thing: I actually think this is an antipattern. `repo` happens to be the same as `panme`, but the two things are not the same concept and don't necessarily change together.

Its pointless to have a nitpick war about this since we don't have an established standard. So no need to change anything. Just couldn't resist mentioning it ;)
