From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Thu, 14 Nov 2019 21:50:45 +0000
Message-ID: <73378.rc346564569@nixpkgs.nixlore.dev>
In-Reply-To: <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev> <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#discussion_r346564569
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/set-session.py b/nixos/modules/services/x11/display-managers/set-session.py
> @@ -0,0 +1,88 @@
> [...]
> +    session_dirs = []
> +    for data_dir in system_data_dirs:
> +        dir = os.path.join(data_dir, "wayland-sessions")
> +        session_dirs.append(dir)
> +        dir = os.path.join(data_dir, "xsessions")
> +        session_dirs.append(dir)
> +
> +    session_files = []

There is [`set`](https://docs.python.org/3.8/library/stdtypes.html#set-types-set-frozenset) for that. Or maybe [ordered-set](https://pypi.org/project/ordered-set/) if we care about the order.
