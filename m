From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Thu, 05 Nov 2026 13:45:20 +0000
Message-ID: <565511.c6659563760@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#issuecomment-6659563760
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105134520.WCSjJlLRyoS305v0yqQFta7E39M8vZR_Mzd4dV3PcDA@z>

The upstream reports are now on the mailing lists:

- gettext (Cc gnulib): https://lists.gnu.org/archive/html/bug-gettext/2026-11/msg00001.html
- bash: https://lists.gnu.org/archive/html/bug-bash/2026-11/msg00004.html

The root cause is in libintl's `setlocale()` override. When AppleLocale is a name libc rejects (e.g. `en_US@rg=fizzzz`, English with a non-default region), its `LC_MESSAGES` fallback calls `CFLocaleCopyPreferredLanguages()` on every call without caching, so it ends up calling CoreFoundation in forked children. gettext 1.0 and bash devel still have this. Until it's fixed upstream, the configure flags in this PR are a good fix for nixpkgs.
