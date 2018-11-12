From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd: disable by default
Date: Mon, 12 Nov 2018 10:59:58 +0000
Message-ID: <50042.c437839238@nixpkgs.nixlore.dev>
In-Reply-To: <50042@nixpkgs.nixlore.dev>
References: <50042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50042#issuecomment-437839238
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej That only works for NSS modules built into Glibc. It won't be able to find e.g. `libnss_myhostname` or `libnss_mymachines` from systemd because they are not in the library search path.
