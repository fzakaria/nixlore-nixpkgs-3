From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: fix qt error at startup
Date: Sat, 26 Jan 2019 12:26:18 +0000
Message-ID: <54484.c457827230@nixpkgs.nixlore.dev>
In-Reply-To: <54484@nixpkgs.nixlore.dev>
References: <54484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54484#issuecomment-457827230
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 The bug is about running QT applications from its nix-store path that were built against another qt version than the one part of the current system closure. This is easily reproducible by building the unstable version from a 18.09 system, but the bug should also exists on 18.09.
