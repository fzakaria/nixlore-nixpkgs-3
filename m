From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 19:59:11 +0000
Message-ID: <43470.c404938167@nixpkgs.nixlore.dev>
In-Reply-To: <43470@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#issuecomment-404938167
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a few more changes necessary, good feedback so far.

Apart from the code review comments, here's some other stuff I need to do:

- [x] fix dfhack md5
- [x] don't hardcode qt version
- [x] let users override dfVersion to pick one other than the default
- [x] update to dfhack 0.44.12-r1
- [x] update to TWBT 6.53
- [ ] ~figure out why TWBT won't work in xf86-video-dummy~ build TWBT from source
- [x] make Therapist install support the MD5 of each DF version
- [x] fix `Git: ` bug in dfhack
- [x] update to Therapist 40.1.2

----

Code review comments:

- [x] inline JSON files
- [ ] `/default.nix`: move let statements into `callPackage wrapper.nix`
- [x] ~look into `/dwarf-therapist/wrapper.nix` buildCommand, probably should be `postBuild`~ just changed it to a normal derivation
