From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Sat, 13 Feb 2021 23:38:02 +0000
Message-ID: <75867.c778693934@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-778693934
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually don't think even other distros have an elegant way to deal with this.
We could have something in the `ssh` module that tries to determine which `askPassword` program to use, and if we run into a situation where we have conflicting programs (these two desktops enabled), we just use the default `${pkgs.x11_ssh_askpass}/libexec/x11-ssh-askpass`. The drawback of this is there isn't an elegant way to choose which askpass program is used in what session you start.

The more complicated alternative could be that the ssh module has a `programs.askPassword.program = "";` and `programs.askPassword.per-session.gnome3.program` `programs.askPassword.per-session.plasma5.program` (rough name). That allows you to configure what program to use per-session, but the `askPassword.program` has a higher priority than `per-session`, a global override if you will. This could then be implemented using`services.xserver.displayManager.sessionCommands` matching on `XDG_CURRENT_DESKTOP`. The option names are terrible but I think this should work.

Personally, I think that being to configure `askPassword` program per-session is a pretty small subsection of users who use multiple desktops. I think option 1 is very simple and would fix the issue of conflicting definitions by driving the logic into the `ssh` module.
