From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeswitch: 1.11.1 -> 1.11.5, sofia_sip: 1.13.17 -> 1.13.20, spandsp3: 3.0.0 -> 3.1.1
Date: Tue, 01 Dec 2026 13:14:15 +0000
Message-ID: <595060.rc4754626469@nixpkgs.nixlore.dev>
In-Reply-To: <595060@nixpkgs.nixlore.dev>
References: <595060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595060#discussion_r4754626469
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201131415.pFHShq7e2PkdtOLQc7IEAzJb2wcs_QTlYpAXX7PhU3E@z>

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -9,6 +9,9 @@
> 
> +- `freeswitch` has been updated to 1.11.4, which removes `mod_com_g729` from its source tree.
> +  `codecs.com_g729` is no longer available in the module set passed to `freeswitch.override { modules = ...; }`.

We should be able to backport this change to 26.11. Maybe add this to 26.11 release notes?
Also com_g729 is not enabled by default, change log entry probably not really needed
