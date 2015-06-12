From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird fontforge dependency in NixOS headless image
Date: Fri, 12 Jun 2015 03:14:52 +0000
Message-ID: <8301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8301
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm building a NixOS EC2 headless image. When rebuilding from the latest master, I noticed I was building fontforge, which seemed odd. Turns out `dejavu-fonts` depends on `fontforge`, and `config.fontconfig.enable` defaults to `true`, and when `true` it pulls in a default list of `fonts.fonts`, which includes `dejavu-fonts`.

Not sure which part of that chain is the wrong one, but I'm inclined to say that `fontconfig.enable` shouldn't default to `true` unless you have some sort of graphical system.

cc @ttuegel since you seem to have a decent amount of experience in that space.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8301
