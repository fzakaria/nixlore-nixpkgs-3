From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Sat, 19 Mar 2016 00:47:45 +0000
Message-ID: <14019.c198595197@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-198595197
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara  I did a quick test with `16.09pre78286.0bf8a1a` and as far as I can tell it is working fine on my test machine.
As input methods are related to other parts of the system, the cause might be somewhere else.

Could you check the following?
- Are there methods enabled in the fcitx settings? (settings can be opened by running `fcitx-config-gtk3`). Input methods has to be added in the `Input Method` list before they can be used.
- In the same settings, on the `Global Settings` tab, you can check and change the default shortcuts for triggering and switching the input methods. You can try to change the shortcut to check if another application was already using `ctrl+space`.
- if you use a system tray, is there the fcitx icon (keyboard looking icon) in it?
- if you right click the system tray icon, a menu will open and you can change the input method from it. Does changing the input from there works?
- `ctrl+space` is by default the trigger key, some methods like `hangul` need to press other keys to enable non alphabet input. You can try to use `ctrl+shift` to switch to another enabled input method to see if input is working there.
- updating `fcitx-mozc` and not rebooting will sometimes make `fcitx` freeze for some time, and then display an alert complaining about mozc server already running. An easy fix is to restart the machine.
- Fcitx uses special plugins for each application toolkit, it happens that sometimes there is a problem with a specific plugin and fcitx is not working with that toolkit. Can you try to use the shortcut in different toolkit applications (Qt4, Qt5, GTK2, GTK3) to see if any is working?
