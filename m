From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Mon, 04 May 2020 13:05:32 +0000
Message-ID: <84826.c623451612@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-623451612
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple I don't think this issue is the place to talk about this, so I'm trying to be short. Actually, a lot of fixed output derivations with `hashMode = recursive` (`fetchFromGithub` for instance) are really suitable for "mirroring", because they only consider the content of the archive and not the container itself. Software Heritage people don't want to store archives. They prefer to store source code and build archives on-demand. However, tar archives are not designed to be reproducible. This means a release archive coming from GitHub doesn't have the same hash than the same release coming from Software Heritage (concretely the file owners are not identical for instance).
I would be happy to elaborate, but I don't want to "pollute" this issue with unrelated topics...
