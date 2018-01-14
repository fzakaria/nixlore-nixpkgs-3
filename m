From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: init at 0.29
Date: Sun, 14 Jan 2018 15:08:49 +0000
Message-ID: <33858.rc161400622@nixpkgs.nixlore.dev>
In-Reply-To: <33858.patch.cb6a25db0aff@nixpkgs.nixlore.dev>
References: <33858@nixpkgs.nixlore.dev> <33858.patch.cb6a25db0aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33858#discussion_r161400622
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/spectre-meltdown-checker/default.nix b/pkgs/tools/security/spectre-meltdown-checker/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "spectre-meltdown-checker";
> +    rev = "v${version}";
> +    sha256 = "14i9gx1ngs3ixjirlx4qd87pmac916rvv9y61a5f7nl0dig4awl4";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace spectre-meltdown-checker.sh \
> +      --replace /bin/echo echo \

there is a trailing `\` here. Probably leftover from the previous version.
