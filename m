From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bless: init at 0.6.2
Date: Sun, 15 Dec 2019 13:51:45 +0000
Message-ID: <75670.rc357980372@nixpkgs.nixlore.dev>
In-Reply-To: <75670.patch.72337bec2269@nixpkgs.nixlore.dev>
References: <75670@nixpkgs.nixlore.dev> <75670.patch.72337bec2269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75670#discussion_r357980372
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bless/default.nix b/pkgs/applications/editors/bless/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    done
> +
> +    export PATH="$PWD/_bin:$PATH"
> +
> +    # and it also wants to install that file
> +    touch ./doc/user/bless-manual.omf
> +
> +    ./autogen.sh

Does not `preAutoreconf` work?
