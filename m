From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volctl: init at 0.6.2
Date: Fri, 20 Dec 2019 12:39:45 +0000
Message-ID: <75949.rc360355927@nixpkgs.nixlore.dev>
In-Reply-To: <75949.patch.760e49e5f597@nixpkgs.nixlore.dev>
References: <75949@nixpkgs.nixlore.dev> <75949.patch.760e49e5f597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75949#discussion_r360355927
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/volctl/default.nix b/pkgs/tools/audio/volctl/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  strictDeps = false;
> +
> +  postPatch = ''
> +    # The user can set a mixer application in the preferences. The
> +    # default is pavucontrol. Do not hard code its path and hope it
> +    # can be found in $PATH.
> +
> +    substituteInPlace volctl/app.py --replace /usr/bin/pavucontrol pavucontrol

any work with upstream to fix that ? seems odd to hardcode a path to pavucontrol
