From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Thu, 14 Nov 2019 21:57:33 +0000
Message-ID: <73378.rc346567253@nixpkgs.nixlore.dev>
In-Reply-To: <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev> <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#discussion_r346567253
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/set-session.py b/nixos/modules/services/x11/display-managers/set-session.py
> @@ -0,0 +1,88 @@
> [...]
> +        if os.path.exists(built_path):
> +            session_files.append(built_path)
> +
> +    session_files = list(dict.fromkeys(session_files))  # Remove duplicates
> +
> +    # Sorta deal with duplicate wayland-sessions and xsessions.
> +    # Needed for the situation in gnome-session.
> +    for i, file in enumerate(session_files):

We do not use the index anywhere.

```suggestion
    for file in session_files:
```
