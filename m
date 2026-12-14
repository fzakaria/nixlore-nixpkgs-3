From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianoteq: copy LV2 binaries to /lib/lv2
Date: Mon, 14 Dec 2026 08:30:04 +0000
Message-ID: <601952.c7692370870@nixpkgs.nixlore.dev>
In-Reply-To: <601952@nixpkgs.nixlore.dev>
References: <601952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601952#issuecomment-7692370870
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214083004.1uvnwp8Jc76-hQoqvPLLkJclAl8XyNT8ZA97Uqv7OH8@z>

Thanks!
One suggestion, though: use a symlink instead of a copy. cp -r puts every .lv2 bundle in the closure twice, and autoPatchelf processes the same .so twice. A symlink from lib/lv2 gives LV2 hosts the same thing, and they already follow symlinked bundles, since every bundle in a NixOS profile's lib/lv2 is one.
