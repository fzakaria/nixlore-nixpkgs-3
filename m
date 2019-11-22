From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Fri, 22 Nov 2019 22:58:37 +0000
Message-ID: <73378.rc349827363@nixpkgs.nixlore.dev>
In-Reply-To: <73378.rc346577302@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev> <73378.rc346577302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#discussion_r349827363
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

How about @jtojnar?
```diff
diff --git a/nixos/modules/services/x11/display-managers/set-session.py b/nixos/modules/services/x11/display-managers/set-session.py
index 1c0810fadbf..7e883372f69 100755
--- a/nixos/modules/services/x11/display-managers/set-session.py
+++ b/nixos/modules/services/x11/display-managers/set-session.py
@@ -78,7 +78,10 @@ def main():
                 )
                 user.set_x_session(session)
             else:
-                raise Exception(f"Couldn't figure out session type for {session_file}")
+                logging.error(
+                    f"Couldn't figure out session type for {session_file}"
+                )
+                sys.exit(1)
 
 
 if __name__ == "__main__":
```
