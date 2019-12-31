From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.3 -> 2.3.1
Date: Tue, 31 Dec 2019 18:19:49 +0000
Message-ID: <76736.c569969540@nixpkgs.nixlore.dev>
In-Reply-To: <76736@nixpkgs.nixlore.dev>
References: <76736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76736#issuecomment-569969540
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.3.1 changes the handling of /nix/var/nix/{profiles,gcroots} in an incompatible way so it's not really appropriate for a stable channel.

If we do backport it, then we probably need to cherry-pick 4e0d6a5ff8157e6aacb1ef0b948d0b7dca36341f, otherwise the security fixes in 2.3.1 are kind of pointless. Maybe also 27d2857a9927aa197b9679b9a2dcf59b97c06907 and 9d0de0dc57ce97ab9cc3d73a66e914d718e4af3b
