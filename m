From: "trizinix" <trizinix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add alacritty
Date: Tue, 28 Mar 2017 23:51:21 +0000
Message-ID: <21801.c289939764@nixpkgs.nixlore.dev>
In-Reply-To: <21801@nixpkgs.nixlore.dev>
References: <21801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21801#issuecomment-289939764
X-GitHub-Login: trizinix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following works for me: [default.nix](https://gist.github.com/trizinix/10c0e165d71529e916c2103be6a17bc7)
I used stable rust instead of nightly:
```
alacritty = callPackage ../applications/misc/alacritty {
  inherit (xorg) libXcursor libXxf86vm libXi;
};
```
