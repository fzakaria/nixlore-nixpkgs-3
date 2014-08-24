From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix many package descriptions
Date: Sun, 24 Aug 2014 20:34:49 +0000
Message-ID: <3771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3771
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(My OCD kicked in today...)

Remove repeated package names, capitalize first word, remove trailing
periods and move overlong descriptions to longDescription.

I also simplified some descriptions as well, when they were particularly
long or technical, often based on Arch Linux' package descriptions.

I've tried to stay away from generated expressions (and I think I
succeeded).

Some specifics worth mentioning:
- cron, has "Vixie Cron" in its description. The "Vixie" part is not
  mentioned anywhere else. I kept it in a parenthesis at the end of the
  description.
- ctags description started with "Exuberant Ctags ...", and the
  "exuberant" part is not mentioned elsewhere. Kept it in a parenthesis
  at the end of description.
- nix has the description "The Nix Deployment System". Since that
  doesn't really say much what it is/does (especially after removing
  the package name!), I changed that to "Powerful package manager that
  makes package management reliable and reproducible" (borrowed from
  nixos.org).
- Tons of "GNU Foo, Foo is a [the important bits]" descriptions
  is changed to just [the important bits]. If the package name doesn't
  contain GNU I don't think it's needed to say it in the description
  either.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3771
base-commit: 2a6c7e2874a3ada9b1c544db61402e03091556db
