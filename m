From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis build fails more often than it doesn't
Date: Mon, 02 Nov 2015 12:06:18 +0000
Message-ID: <6652.c152999440@nixpkgs.nixlore.dev>
In-Reply-To: <6652@nixpkgs.nixlore.dev>
References: <6652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6652#issuecomment-152999440
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By looking at first two pages of PRs (50 PRs), I've noticed following issues with travis-ci:

1) 9 builds ran out of memory (example https://travis-ci.org/NixOS/nixpkgs/builds/88628057)
2) 2 builds stopped because of no output (example https://travis-ci.org/NixOS/nixpkgs/builds/88626974)
3) 4 builds failed on merge conflict (example https://travis-ci.org/NixOS/nixpkgs/builds/88626701)
4) 3 builds failed due to longer output than 4MB (example https://travis-ci.org/NixOS/nixpkgs/builds/88621524)
5) 6 builds successfully caught an error
6) 1 build failed because PR had no title (example https://travis-ci.org/NixOS/nixpkgs/builds/87937406)

The rest of the builds passed. Now, I'd say we can address all of these:

1) Fixed in 11b123662717ad20c3bb3100503786b35adfb158
2) This one is the hardest to solve reliably. More memory will help, but we should limit travis when changes are too big. I'd consider this one an positive, meaning it's mass-rebuild. See https://github.com/madjar/nox/issues/28
3) I haven't dig into merge conflict, but merge buttons seems to be green. Needs investigation.
4) Possible solutions:
- slience `curl`
- implement http://docs.travis-ci.com/user/uploading-artifacts/ 
- or my most favourite, fix https://github.com/NixOS/nix/issues/443

5) YAY
6) Should be fixable in `nox` https://github.com/madjar/nox/issues/29
