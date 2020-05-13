From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Wed, 13 May 2020 20:19:21 +0000
Message-ID: <87653.c628223651@nixpkgs.nixlore.dev>
In-Reply-To: <87653@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#issuecomment-628223651
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @doronbehar, thanks! I had a bit of a scan through the discourse when I was first stuck on `rusty_v8` being annoying & I was going to read more indepth if I couldn't get `rusty_v8` to compile with it's static `.a` lib.

From my experience playing with building deno & from what I know about v8 is it's a pita to build from source. This build is already around 12mins long on my `i7-8850H (12) @ 4.3GHz` (need to time it) and 45mins long on a Raspberry Pi 4 `(4) @ 1.5GHz` ([see above](https://github.com/NixOS/nixpkgs/pull/87653#issuecomment-628164357).

As far as I can tell the node packages also don't build v8 from source:
[nodejs.nix common](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/nodejs.nix)
[v14.nix version & sha for v0.14.2](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/v14.nix)
[node-v14.2.0.tar.xz it downloads](https://nodejs.org/dist/v14.2.0/node-v14.2.0.tar.xz)
[hydra build of node v0.14.2](https://hydra.nixos.org/build/119103115)
[raw log from build of node v0.14.2](https://nix-cache.s3.amazonaws.com/log/0a3s7v2bnvg4gfjpzyysp93q0sw4kdb3-nodejs-14.2.0.drv)

`tools/make-v8.sh` doesn't seem to be called in the logs (other than it's shebang being replaced automatically)
And no mention of `V8_BUILD_OPTIONS`, `cd deps/v8`, `d8`, `v8_target_cpu=`, `out.gn` from that script.
(some of the eyecatching parts of those scripts)

[hydra build for v8](https://hydra.nixos.org/build/118954874)
[raw log from build of v8](https://nix-cache.s3.amazonaws.com/log/7qfwj2wvg4n5gq4iwfqfx74a3qf5gi56-v8-7.4.255.drv)

Also note the node build was "only" "1h 22m 21s" but just v8 on it's own is "2h 29m 29s"!!!

---

I could be wrong, there could be a load of tests in the v8 run that aren't needed for node etc. but this seems like more than enough depth for the build. Most package managers will just take the bin from the release and you're done. (Kinda like my [first iteration](https://github.com/NixOS/nixpkgs/commit/c869c1bf60b22b7b5cf34d6813ccd906d7e60d74))

I'll make a discourse account some time soon to make contacting me easier :slightly_smiling_face:
