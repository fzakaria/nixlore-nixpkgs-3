From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Mon, 22 Jul 2019 02:33:18 +0000
Message-ID: <65247.c513617959@nixpkgs.nixlore.dev>
In-Reply-To: <65247@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#issuecomment-513617959
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other notes:

`openjfx11` does not support ARM, but Debian has some patches that add support. I spent a little time trying to integrate them, but gave up because my aarch64 machines don't have enough RAM and there were strange errors on 32-bit ARM.

OpenJDK 8 does not directly support ARM, but there is an upstream branch (which is used by AdoptOpenJDK for their builds) which supports `aarch64`. Again, Debian has some patches that make it work on 32-bit ARM, but I did not try to integrate them.
