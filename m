From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Fri, 30 Apr 2021 00:15:41 +0000
Message-ID: <86257.c829711198@nixpkgs.nixlore.dev>
In-Reply-To: <86257@nixpkgs.nixlore.dev>
References: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257#issuecomment-829711198
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I took that out for a spin, but no dice. Tried @ashkitten's solution as well, but that doesn't seem to work either— it seems something about how Steam launches subprocesses (or our sandboxing infra) has changed since then.

This does resolve the `libtier0_s.so missing` error, but now there's this even more mysterious one in its place:

```
/home/belle/.local/share/Steam/ubuntu12_32/streaming_client: symbol lookup error: /home/belle/.local/share/Steam/ubuntu12_32/streaming_client: undefined symbol: SDL_GameControllerTypeForIndex
```

What *does* work, however, is moving `~/.steam/root/ubuntu12_32/streaming_client` to `~/.steam/root/ubuntu12_32/streaming_client~`, and putting a script in its place that prefixes `LD_LIBRARY_PATH` with `~/.steam/root/ubuntu12_32` and chainloads. I'm definitely not familiar with how steam works internally, but I did snoop through its processes and found env vars `STEAM_LD_LIBRARY_PATH` and `SYSTEM_LD_LIBRARY_PATH` that are absent of our additional paths.

Obviously, replacing files managed by Steam isn't really an option, but I hope this sheds a little more light on the problem.

I will note that even after all of this, I'm still not getting more than a [non-game, generic steam] loading screen— playing around with the firewall suggests that it actually needs more ports to be open than are documented. That belongs in another issue, though, and we can get to that once everyone can actually launch this at all.
