From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Thu, 14 Nov 2019 22:20:06 +0000
Message-ID: <73378.rc346576365@nixpkgs.nixlore.dev>
In-Reply-To: <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev> <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#discussion_r346576365
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/set-session.py b/nixos/modules/services/x11/display-managers/set-session.py
> @@ -0,0 +1,88 @@
> [...]
> +    # Sorta deal with duplicate wayland-sessions and xsessions.
> +    # Needed for the situation in gnome-session.
> +    for i, file in enumerate(session_files):
> +        if len(session_files) < 2:
> +            break
> +        else:
> +            if "/xsessions/" in file:
> +                session_files.remove(file)

:nauseated_face: mutation. What about something like

```python
if any(map(is_session_wayland, session_files)):
    session_files = filter(is_session_wayland, session_files)
else:
    session_files = filter(is_session_xsession, session_files)
    if len(session_files):
        session_files = [session_files[-1]]
    else:
        logging.warning("No session files are found.")
        sys.exit(0) 
```
