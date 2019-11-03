From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLazyBinaries: init build support helper
Date: Sun, 03 Nov 2019 18:39:18 +0000
Message-ID: <71951.c549165929@nixpkgs.nixlore.dev>
In-Reply-To: <71951@nixpkgs.nixlore.dev>
References: <71951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71951#issuecomment-549165929
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the idea! I had a similar project with lazy binding things a while back:

looks awesome! would you recommend any idea or approach in particular, from your experience with that?

> Something like nix-index or the command-not-found db would be necessary to get this working for all commands.

Oh wow, I didn't know, that the cache already offered `*.ls` urls (or `nix-index` for that matter). Are those built by hydra, or on demand?

To be fair, even nix-index will only work for packages built by hydra either. But many more packages will hopefully be caught by the `command = package` default, and it might nudge people towards naming packages that way, as well.

Before pushing towards getting a catalog built, though, I'd like to focus on user experience:
- [ ] symlinking packages into ~/.local/share/nix-lazy-binaries, to protect them from GC
- [ ] Something like
```
$ foo-cmd
Building `foo-cmd-1.3.3.7 (eb3fbc)`
|=====>                        12.5%                                                   |
A previous version of `foo-cmd-1.3.3.7 (f35a43)` is available.
To continue with that version (while downloading the update in the background),
press `Y`

```
