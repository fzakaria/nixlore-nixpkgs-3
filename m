From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 22 May 2019 01:12:24 +0000
Message-ID: <61321.c494614281@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-494614281
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the update wasn't needed, as the behaviour is identical. #61847 fixes meson so systemd can find what's required.

The change made to the meson configuration isn't affecting current cross-builds of systemd, it seems that only `systemd-boot` used `cpu_family` from meson.
