From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Shared libuv in io.js and Node.js
Date: Sun, 22 Feb 2015 12:33:31 +0000
Message-ID: <6513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6513
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Fair warning:** I have currently very little experience with Nix. ![I have ngo idea what I'm doing](http://i.kinja-img.com/gawker-media/image/upload/s--4AFOppDu--/c_fit,fl_progressive,q_80,w_320/18ugghs76a5otjpg.jpg).

---

Following #6234, I'm trying to build Node.js and io.js with a shared libuv instead of the one statically included in the source.

I could build both `iojs` and `nodejs` on NixOS with these updated expressions. I also successfully built `iojsPackages.npm` and `nodePackages.npm` and they seem to work properly.

I currently have a `nox-review wip` build running, however I believe it will fail like #6234 since (at least) the `stream-splitter-transform` package is currently broken.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6513
base-commit: 6e070cb9d90b56c1e4079274a4579c1e5b8d3125
