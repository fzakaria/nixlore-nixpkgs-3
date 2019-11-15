From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Fri, 15 Nov 2019 12:39:37 +0000
Message-ID: <73378.rc346804437@nixpkgs.nixlore.dev>
In-Reply-To: <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev> <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#discussion_r346804437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/set-session.py b/nixos/modules/services/x11/display-managers/set-session.py
> @@ -0,0 +1,84 @@
> [...]
> +            session for session in session_files if is_session_wayland(session)
> +        )
> +    else:
> +        session_files = OrderedSet(
> +            session for session in session_files if is_session_xsession(session)
> +        )
> +
> +    if len(session_files) < 1:

It's not like length can be negative:

```suggestion
    if len(session_files) == 0:
```
