From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Wed, 29 Aug 2018 12:11:42 +0000
Message-ID: <45682.c416930040@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-416930040
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem de-vendoring tinyxml as well. The current version of libyamlcpp is incompatible (changes in iterator API), so we can either stick with the vendored yaml, build an older system yaml, or patch ocio to work with the more recent yaml (I haven't seen any such patches in the wild yet).

Another minor issue I noticed is that the last commit (https://github.com/NixOS/nixpkgs/commit/8ea7ad67fd19f3fc7866084c8648b6fd2d1c79e9#diff-2e251a0e479090d497b6670fee265f97) bumps the package version but doesn't actually change the sources (version is hardcoded in the fetch url). If I do change the fetch url to 1.1.0, it starts requiring git if using system lcms (haven't looked into why yet, something to do with patches) and no longer compiles.

My inclination is to, at least initially, take the lazy route:
* De-vendor lcms and tinyxml, but leave yaml vendored
* Drop the package version back down to match the source url
