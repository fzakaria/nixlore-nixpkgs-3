From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: add record-playback
Date: Fri, 30 Oct 2015 16:21:34 +0000
Message-ID: <10652.c152574079@nixpkgs.nixlore.dev>
In-Reply-To: <10652@nixpkgs.nixlore.dev>
References: <10652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10652#issuecomment-152574079
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Developing with this is somewhat tedious. Changing the `recordCommands` list does not result in fetchgit re-running, assuming something at the (now out of date) hash is cached. So my workflow is:
- edit sha256 to something bogus
- edit `recordCommands`
- `nix-build`, which fails due to hash mismatch
- copy the actual hash ("instead has xxxx")
- `nix-build` again

Is there a better way?
