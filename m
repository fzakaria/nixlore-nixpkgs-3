From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrootenv: add NIX_CHROOTENV_PATH, use UnionFS instead of bind mounts
Date: Thu, 28 Dec 2017 17:02:45 +0000
Message-ID: <33140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33140
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would cut a lot of complexity from chrootenv and related shell scripts: blacklisting, binding, cleanup would all go away, `/host` mount would be redundant. It would also make chrootenv a lot more flexible.

`NIX_CHROOTENV_PATH` is simply a UnionFS path. If not present, it defaults to `/=rw`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33140
