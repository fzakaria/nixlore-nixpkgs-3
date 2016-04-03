From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Remove pkgs aliases
Date: Sun, 03 Apr 2016 15:54:41 +0000
Message-ID: <14398.c205003036@nixpkgs.nixlore.dev>
In-Reply-To: <14398@nixpkgs.nixlore.dev>
References: <14398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14398#issuecomment-205003036
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if I understand this correctly, you just prepend "self." to any self references in a package?

Yes, for any top-level self reference and as long as it does not change the hashes, which is mostly the case, except for packages which are overwitten by the `stdenvOverride`.  I yet have to find what to do for these, but I guess we should make dedicated pull request for these cases.
