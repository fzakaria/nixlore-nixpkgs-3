From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Justify and document use of repositories.git meta attribute or remove it
Date: Mon, 13 May 2019 06:52:21 +0000
Message-ID: <61435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61435
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There's a slew of [undocumented meta attributes](https://github.com/NixOS/nixpkgs/blob/76e2a964750802a93d9f33692acfe63d1df3035e/pkgs/stdenv/generic/check-meta.nix#L187) and one of them that has "68" occurrences is `repositories.git`.

Semantically one can discern that it's probably a link to a git repository, but its purpose and meaning is undocumented so it's left up in the air what or when to use it.
Because of this I don't want to introduce or merge any change in nixpkgs that uses this attribute
unless we **formally ratify it**.

This topic was catalyzed for me in https://github.com/NixOS/nixpkgs/pull/60176#discussion_r278285920 and https://github.com/NixOS/nixpkgs/pull/60198#discussion_r283153287.

My personal stance as of writing is that perhaps there's a need to have a meta attribute when somethings explicitly a source repository. But currently many `homepage` attributes are exactly that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61435
