From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapQtAppsHook: wrap binaries in libexec
Date: Sun, 14 Jul 2019 04:11:40 +0000
Message-ID: <64720.c511171683@nixpkgs.nixlore.dev>
In-Reply-To: <64720@nixpkgs.nixlore.dev>
References: <64720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64720#issuecomment-511171683
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed with `wrapGAppsHook` that if there's binaries at `sbin` that they don't get wrapped.
I'm thinking this was because `move-sbin` `fixupOutputHooks` came after `wrapGAppsHook` so they don't get touched.

Mentioning because I'd think `wrapQtAppsHook` could inherit that issue.
