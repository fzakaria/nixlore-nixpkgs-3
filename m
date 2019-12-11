From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 16:22:03 +0000
Message-ID: <53843.rc356697560@nixpkgs.nixlore.dev>
In-Reply-To: <53843.rc356297766@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.rc356297766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356697560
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

The purpose of `DesktopNames` is setting `XDG_CURRENT_DESKTOP` environment variable. Given that the variable is primarily used for filtering desktop files, it makes little sense to use our `DE_NAME+WM_NAME`, as nothing will know about them and use them. Well known desktop environments will use upstream session files.
