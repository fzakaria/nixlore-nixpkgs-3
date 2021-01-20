From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feed2mail: init at 2020-03-10
Date: Wed, 20 Jan 2021 15:26:12 +0000
Message-ID: <82268.rc561051826@nixpkgs.nixlore.dev>
In-Reply-To: <82268.patch.e2d1890b08f6@nixpkgs.nixlore.dev>
References: <82268@nixpkgs.nixlore.dev> <82268.patch.e2d1890b08f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82268#discussion_r561051826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/feed2mail/default.nix b/pkgs/tools/misc/feed2mail/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python2Packages; [ html2text feedparser ];
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +
> +    # hackedy hack
> +    echo "#!/usr/bin/env python" | cat - feed2mail.py > $out/bin/feed2mail.py

Can we use makewrapper here?
