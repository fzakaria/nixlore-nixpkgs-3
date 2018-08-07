From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Tue, 07 Aug 2018 10:15:38 +0000
Message-ID: <44515.c411007528@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-411007528
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... except not quite - for example all of [these meson attributes are being set](https://github.com/NixOS/nixpkgs/blob/23fd014bf1d41e9f064c49a9ca93c1f5f7112252/pkgs/development/tools/build-managers/meson/setup-hook.sh#L14) "under the hood".

I am approaching it from a standpoint of:
- The project must build and install cleanly with *just* Meson; Nix must be orthogonal to this
- A Meson-only build and a Nix build should give very similar results in terms of final file placement, etc.

I don't remember the exact issue why the 'meson' package didn't build for me out-of-the-box, but my takeaway from reading [setup-hook.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/meson/setup-hook.sh#L14) was "probably easier to simply declare my build steps directly".

52+ lines of BASH -> 11 lines directly in the Nix derivation.
#win 

I'm certain that as I get more familiar with Nix I'll realize the error of my ways (and better understand the interaction between variables in nix and what is actually run in BASH when hooks are executed, where/when environment variables like `@cc@` are constructed, etc) and move to the `meson` package.

I think part of the trouble is that, being a new and very fast-growing project, Nix itself requires some experience with internals - there is no single-source-of-truth like [the GCC manual](https://gcc.gnu.org/onlinedocs/gcc-8.2.0/gcc.pdf) or the glibc man pages. Nix has *lots* of documentation (and some of the most helpful people I've met in OpenSource ... seriously, the amount of work you've done to help me resolve this is really appreciated - beer owed when we cross paths at a conference sometime), but the structure or "con-ops" is hard to glimpse coming from the outside.

From my part I'll keep trying to grok Nix as I integrate it with all my projects, hoping I can also start contributing and helping to improve the learning curve for newcomers.
