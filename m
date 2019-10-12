From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Sat, 12 Oct 2019 04:30:11 +0000
Message-ID: <69559.c541283711@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541283711
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Yeah that was a bit too late for me last night. But I'm glad to see a lot of progress on identifying the issue. Thanks.

Exploring the `GTK_PATH` angle, expanding the path I get the following:
```
/home/wkral/.nix-profile/lib/gtk-2.0:/home/wkral/.nix-profile/lib/gtk-3.0:/etc/profiles/per-user/wkral/lib/gtk-2.0:/etc/profiles/per-user/wkral/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0
```
But none of those directories exist. When adding the `gtk3` or `gtk3.out`the `/run/current-system/sw/lib/gtk-*` get added. What's really weird for me is that on the `19.09` channel those directories still don't exist but the printers show in the dialog. I have no idea how that's happening since searching through directories under this state I can't find any of the `printbackends/*.so` files.

@worldofpeace To actually fix this issue, I would guess there are probably two ways to go about this. First, as @doronbehar pointed out most of the desktop environments add `gtk3.out` to the `environment.systemPackages` Perhaps that should be done for the set of window managers as well like sway and i3.

Second, it would seem that things that depend on `gtk3` could possibly add it to the `systemPackages` or if there is some other mechanism to make it a runtime dependency. Perhaps that would be conditional on having printing enabled?

Any advice on what would be the preferred way? Maybe there is still something missing to explain why things are working on `19.09`?
