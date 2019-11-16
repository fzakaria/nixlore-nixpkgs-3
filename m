From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-matrix: pname, fix cflags, restore hardening
Date: Sat, 16 Nov 2019 07:23:26 +0000
Message-ID: <65427.c554612784@nixpkgs.nixlore.dev>
In-Reply-To: <65427@nixpkgs.nixlore.dev>
References: <65427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65427#issuecomment-554612784
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped build system touchup, letting NIX_CFLAGS_COMPILE additions override the `-O0 -Werror`, thanks.  Only reason I initially removed the problematic flags was a trade-off ... to avoid needing to know what "default" cflags would be were those not specified.

Benefit of this approach is it's less likely (I'd guess) to need attention in a future update :).

I don't really have any preference, just explaining since was revisiting to address comment I missed for some time O:).
