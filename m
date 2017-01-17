From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slim changes session type to "xterm" after an failed login attempt
Date: Tue, 17 Jan 2017 21:28:44 +0000
Message-ID: <21958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21958
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When logging in with slim, if I entered my password correctly the first time, i3 is started as expected. If not, xterm appears to be started instead.

After doing some research I came across #4300, where it almost seems like the *opposite* problem is occurring (the user's desired display/window manager only starts if the password was entered incorrectly at least one).

I then tried again and I was indeed able to see that the session type that slim will use after login changed from the default and desired "none + i3" to be completely blank. Pressing F1 at this point allowed me to cycle it through "xterm", "xterm + i3" and back to "none + i3". (On a somewhat unrelated note, I would probably have noticed this earlier if the default styling for this text wasn't "white on almost-white").

### Steps to reproduce

1. Set up a VM as follows:
```bash
git clone https://github.com/NixOS/nixpkgs
cat >configuration.nix <<EOF
{
  users.mutableUsers = false;
  users.users.root.password = "root";
  users.users.test.password = "test";
  users.users.test.isNormalUser = true;
  services.xserver.enable = true;
  services.xserver.windowManager.i3.enable = true;
}
EOF
nixos-rebuild build-vm -I nixpkgs=./nixpkgs -I nixos-config=./configuration.nix
result/bin/run-nixos-vm
```
2. Log in to VM as user "test", password "test". The i3 window manager starts up.
3. Close and restart the VM.
4. Log in using any credentials other than test/test or root/root. The login attempt will be denied by slim. The session type changes from "none + i3" to "".
5. Log in as user "test", password "test". User is logged in and xterm is started.

## Technical details

* System: NixOS 17.03.git.3ab26fd (Gorilla) [nixpkgs master, as of time of writing]
* Nix version: 1.11.6
* Nixpkgs version: 17.03.git.3ab26fdb70 [master, as of time of writing]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21958
