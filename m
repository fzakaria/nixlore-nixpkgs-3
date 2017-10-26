From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5.11.1 shows black screen after login through sddm
Date: Thu, 26 Oct 2017 12:22:14 +0000
Message-ID: <30789.c339648217@nixpkgs.nixlore.dev>
In-Reply-To: <30789@nixpkgs.nixlore.dev>
References: <30789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30789#issuecomment-339648217
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, problem solved although I don't know exactly what is going on...

So for some reason ```KWIN_COMPOSE=O``` was set which seems to have broken kwin. This should autodetect the correct OpenGL version to use (1, 2 or ES 2) ref https://community.kde.org/KWin/Environment_Variables#KWIN_COMPOSE. My ugly workaround was to create the following file ```~/.config/plasma-workspace/env/a.sh``` with execute permissions and with the contents:

```sh
export KWIN_COMPOSE=O2
```

I named it ```a.sh``` to ensure it was run before anything else.

Now oddly enough, when the desktop is up, KWIN_COMPOSE is still set to "O" so it is being overridden somewhere again which also means that ```kwin_x11 --replace``` will bring us back to a black screen.

On the laptop, KWIN_COMPOSE is set to O2 right from the get-go so it looks like there is some auto-detection in kwin going wrong.

*Update*: turns out I was setting the variable:
```nix
{
  environment.variables = { KWIN_COMPOSE = "O"; };
}
```
But for reasons unknown that stopped working with plasma/kwin 5.11 whereas that was OK before. Specifically what I needed was this for things to work:
```nix
{
  environment.variables = { 
    KWIN_COMPOSE = "O2"; 
    KWIN_OPENGL_INTERFACE = "egl";
  };
}
```
