From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volctl: init at 0.6.2
Date: Fri, 20 Dec 2019 14:35:16 +0000
Message-ID: <75949.rc360397953@nixpkgs.nixlore.dev>
In-Reply-To: <75949.rc360355927@nixpkgs.nixlore.dev>
References: <75949@nixpkgs.nixlore.dev> <75949.rc360355927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75949#discussion_r360397953
X-GitHub-Login: romildo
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

I have submitted a PR to upstream.
