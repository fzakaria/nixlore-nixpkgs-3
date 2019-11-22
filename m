From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Fri, 22 Nov 2019 22:15:36 +0000
Message-ID: <73378.rc349816622@nixpkgs.nixlore.dev>
In-Reply-To: <73378.rc346577302@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev> <73378.rc346577302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#discussion_r349816622
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/set-session.py b/nixos/modules/services/x11/display-managers/set-session.py
> @@ -0,0 +1,88 @@
> [...]
> +                user.set_session(session)
> +            elif is_session_xsession(session_file):
> +                logging.debug(
> +                    f"Setting session name: {session}, as we found the existing xsession: {session_file}"
> +                )
> +                user.set_x_session(session)
> +            else:
> +                raise Exception(f"Couldn't figure out session type for {session_file}")

@adisbladis Same. I was thinking if I ever had to debug this I'd want warnings, exceptions, and errors.
