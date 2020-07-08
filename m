From: "xenoscopic" <xenoscopic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutagen doesn't install mutagen agents
Date: Wed, 08 Jul 2020 01:42:39 +0000
Message-ID: <81219.c655229953@nixpkgs.nixlore.dev>
In-Reply-To: <81219@nixpkgs.nixlore.dev>
References: <81219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81219#issuecomment-655229953
X-GitHub-Login: xenoscopic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All three options are reasonable ideas, though I would prefer to avoid (3) since it would significantly increase the number of assets attached to each GitHub release (which is probably already too high).  The individual agent binaries for linux/amd64 that you mentioned are sort of a special case for some experimental container integration features, so I'd prefer to avoid expanding them to every platform.  I also don't know if many users want to go through the trouble of filtering the remote platform support that they want, though if that's something users are interested in then I'm certainly willing to try to support that.1

Option (2) is possible without too much effort, though I don't think it adds much value over option (1).

Additionally, if option (1) is already going to be used to download the release bundle, it might as well just pull the `mutagen` binary out of the release bundle as well and save the complexity of a local build.

In any case, the current package should have the build of `cmd/mutagen-agent` removed since it won't really be of any use.

Let me know if option (1) will work and if there's anything I can do to help.

---

1 I think a better long-term solution is to provide two download variants: a "full" agent bundle that includes all platforms and a "slim" agent bundle that just includes commonly used platforms.

---

P.S. Thanks for helping to support this!
