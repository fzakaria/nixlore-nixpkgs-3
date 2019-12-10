From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 22:18:21 +0000
Message-ID: <53843.rc356308634@nixpkgs.nixlore.dev>
In-Reply-To: <53843.rc356297766@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.rc356297766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356308634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -365,6 +373,63 @@ in
> [...]
> +            text = ''
> +              [Desktop Entry]
> +              Version=1.0
> +              Type=XSession
> +              TryExec=${script}
> +              Exec=${script}
> +              Name=${sessionName}
> +              Comment=

Hmm https://gitlab.freedesktop.org/xdg/xdg-specs/commit/729a8f2dde47694890d87f6e3f91527659f85834

Not sure what would the value be, though.
