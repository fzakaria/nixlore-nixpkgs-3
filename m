From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaLulzbot: Fix build breakage around OpenMP compatibility
Date: Sun, 29 Mar 2020 15:59:51 +0000
Message-ID: <83604.c605658666@nixpkgs.nixlore.dev>
In-Reply-To: <83604@nixpkgs.nixlore.dev>
References: <83604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83604#issuecomment-605658666
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking for an upstream fix --

The immediate cause: GCC 9, as documented in https://gcc.gnu.org/gcc-9/porting_to.html#ompdatasharing, is enforcing OpenMP 5.0 (vs 3.1) semantics. This confirms `firstprivate` (or, as an alternative, dropping `default(none)`) as equivalent to legacy behavior.

Upstream Cura filed this as https://github.com/Ultimaker/CuraEngine/issues/984. Their final fix is a bit more involved as it attempts to retain compatibility with older versions of gcc; not sure if that's a goal here.
