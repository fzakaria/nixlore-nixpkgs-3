From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racerd: 2019-03-20 -> unstable-2019-09-02
Date: Fri, 04 Oct 2019 07:48:56 +0000
Message-ID: <70313.c538286462@nixpkgs.nixlore.dev>
In-Reply-To: <70313@nixpkgs.nixlore.dev>
References: <70313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70313#issuecomment-538286462
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to revert the backport, as the bump actually breaks builds for rust<1.38. This will still need to be backported if we decide to bump rustc for 19.09

revert https://github.com/NixOS/nixpkgs/commit/4a10b030ce9a67c3c04e72e315460432248050f4

EDIT:
hydra failure: https://hydra.nixos.org/build/102618306
