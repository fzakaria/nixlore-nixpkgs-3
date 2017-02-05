From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerdp: 20160909 -> 20170201 and rename freerdpStable to freerdp_legacy
Date: Sun, 05 Feb 2017 05:02:17 +0000
Message-ID: <22432.c277497833@nixpkgs.nixlore.dev>
In-Reply-To: <22432@nixpkgs.nixlore.dev>
References: <22432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22432#issuecomment-277497833
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized when trying to build ```freerdpStable``` that it was marked as broken back in September: https://github.com/NixOS/nixpkgs/commit/4c0b07ce1eb680f67cb28cf952ef14657779cf6a

If I remove ```broken = true;``` I can actually build it. Should we unmark it and then patch the 2 derivations that depend on it to use ```freerdp_legacy``` instead?
