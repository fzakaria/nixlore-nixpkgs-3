From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Fri, 22 Nov 2019 22:02:28 +0000
Message-ID: <73378.rc349812758@nixpkgs.nixlore.dev>
In-Reply-To: <73378.rc346577302@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev> <73378.rc346577302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#discussion_r349812758
X-GitHub-Login: adisbladis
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

`sys.exit` does not convey any semantic meaning of why the failure happened, it also doesn't provide a stack trace.
In this case I think a `raise` is much better.
