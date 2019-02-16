From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.dconf: fix build on Darwin
Date: Sat, 16 Feb 2019 00:49:24 +0000
Message-ID: <55800.c464264510@nixpkgs.nixlore.dev>
In-Reply-To: <55800@nixpkgs.nixlore.dev>
References: <55800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55800#issuecomment-464264510
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning Good point! Perhaps I can do an if with attrs merge

```nix
stdenv.mkDerivation (rec {
} // optionalAttrs stdenv.isDarwin { patches = [ ... ]; })
```
