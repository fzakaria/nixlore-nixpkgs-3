From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Mon, 10 Jan 2022 17:08:18 +0000
Message-ID: <34084.c1009138947@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1009138947
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've finally succeeded in making chrome-remote-desktop work.
Here is the gist. [https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed)

Help from @jtojnar was crucial.  I really appreciate your help! i cannot thank you enough :)

I have a few question though.

1. In `default.nix`, I have added the following 6 lines in `patchPhase` which allow me to access into the existing local X-session.
```
    substituteInPlace $out/$replacePrefix/chrome-remote-desktop --replace "FIRST_X_DISPLAY_NUMBER = 20" "FIRST_X_DISPLAY_NUMBER = 0"
    substituteInPlace $out/$replacePrefix/chrome-remote-desktop --replace "while os.path.exists(X_LOCK_FILE_TEMPLATE % display):" "# while os.path.exists(X_LOCK_FILE_TEMPLATE % display):"
    substituteInPlace $out/$replacePrefix/chrome-remote-desktop --replace "display += 1" "# display += 1"
    substituteInPlace $out/$replacePrefix/chrome-remote-desktop --replace "self._launch_x_server(x_args)" "display = self.get_unused_display_number()"
    substituteInPlace $out/$replacePrefix/chrome-remote-desktop --replace "if not self._launch_pre_session():" "self.child_env[\"DISPLAY\"] = \":%d\" % display"
    substituteInPlace $out/$replacePrefix/chrome-remote-desktop --replace "self.launch_x_session()" "# self.launch_x_session()"
```
So when I remotely access my laptop through iPad, what I see and control in iPad is identical to labtop and vice-versa.

Without the above 6 lines, if I remotely access my laptop through iPad, I can't see any applications already opened in laptop. Controlling the new session through iPad has no effect on laptop.

Obviously, the original version of the program should be respected. So when going through `patchPhase`, it should be possible to switch between the version with and without the above 6 lines. I have tried declaring new boolean option `newSession` in `chrome-remote-desktop.nix` and use `lib.optionalString (!config.services.xserver.chrome-remote-desktop.newSession)` but it failed. What is the standard way to implement this?

2. Based on my gist, Is it enough to add the package to Nixpkgs or do I need to improve the code?

3. If it is enough, then where would you recommend to put them?
For `default.nix`, maybe [https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/applications/networking/browsers/chromium](https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/applications/networking/browsers/chromium) here?
For `chrome-remote-desktop.nix`, maybe [https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/programs](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/programs) here?
I've never added any package so I don't want to ruin the consistency of where the packages and module goes.
