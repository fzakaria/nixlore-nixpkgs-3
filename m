From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Sat, 06 Apr 2019 15:09:19 +0000
Message-ID: <57027.c480511539@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-480511539
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some fallout on staging from setting `vala = vala_0_44` on staging: https://hydra.nixos.org/eval/1512845?filter=gnome3&compare=1512812

In particular ibus fails to build: https://hydra.nixos.org/build/91681314
```
emojier.vala:1070.49-1071.42: error: Assignment: Cannot convert from `GLib.SList<string>' to `GLib.SList<weak string>?'
emojier.vala:1074.51-1074.61: error: The name `annotations' does not exist in the context of `IBusEmojier.show_candidate_panel'
            foreach (unowned string annotation in annotations) {
                                                  ^^^^^^^^^^^
```
Tried building `ibus` with `vala-0.44.2`, but that didn't fix it, so I'm guessing we should set `0.42` as a default for now? cc @worldofpeace
