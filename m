From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jay: init modules and add myself as maintainers list
Date: Tue, 22 Dec 2026 14:46:24 +0000
Message-ID: <600167.c7955308317@nixpkgs.nixlore.dev>
In-Reply-To: <600167@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167#issuecomment-7955308317
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Additionally, I've seen that your nixos module doesn't produce a config file for [jay](https://mahkoh.github.io/jay/book/configuration/index.html). Do you want it to configure without nixos or is the config file generator just missing?
> >
> >
> > actually, i wasn't planning to do the config declarative thingy, maybe thats more of a home-manager burden. for now i just want jay to work in my system.
>
> To be honest, I don't think this will work as expected. Could you please add/run some tests to verify that jay meets the minimum requirements for functioning as a Wayland compositor? For example, creates it a '.desktop' filles so that it can be found by other sessions and window managers, such as the GameScope session? Also, please provide a screenshot of the current default session that a user can expect if they use programs.jay.enable = true. Users shouldn't be faced with a black window and be left wondering what's going on.

i think i see what you meant, i hit some sort of problems when i tested this so i'll simplify things up:

1. i tested with both normal tty and kmscon-launch-gui, both works, both can use obs, xwayland apps
2. i tested with sddm, can't launch, the sddm itself i can't even use my own mouse, idk why, even with programs.jay.enable = false, sddm still can't use mouse
3. i tested with gdm, works, it detects jay, detects niri, and my other compositors. can use obs, xwayland
4. i tested with ly, it works, detects jay, and all other compositor, obs, xwayland, works
https://github.com/user-attachments/assets/fd3b7d54-b62a-49cb-a819-b84367696260
https://github.com/user-attachments/assets/dcc1dd28-b2bb-44c9-ab85-d70518464980

(ps, unrelated question, if you know why i can't use sddm let me know, maybe there is something that sddm changed that i don't know that this is normal sddm works now i presume?)
