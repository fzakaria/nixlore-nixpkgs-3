From: "ZackaryLoevseth" <ZackaryLoevseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeswitch: 1.11.1 -> 1.11.5, sofia_sip: 1.13.17 -> 1.13.20, spandsp3: 3.0.0 -> 3.1.1
Date: Fri, 18 Dec 2026 02:52:01 +0000
Message-ID: <595060.rc4972255777@nixpkgs.nixlore.dev>
In-Reply-To: <595060.rc4754626469@nixpkgs.nixlore.dev>
References: <595060@nixpkgs.nixlore.dev> <595060.rc4754626469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595060#discussion_r4972255777
X-GitHub-Login: ZackaryLoevseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -9,6 +9,9 @@
> 
> +- `freeswitch` has been updated to 1.11.4, which removes `mod_com_g729` from its source tree.
> +  `codecs.com_g729` is no longer available in the module set passed to `freeswitch.override { modules = ...; }`.

Dropped the release note, agreed it's not needed since com_g729 isn't on by default.

I also moved this to freeswitch 1.11.5, the security release from 8 Dec. It needs sofia-sip >= 1.13.20 and a system libsrtp2, so sofia_sip goes to 1.13.20 and freeswitch now takes srtp. Rebased on master, which already has the glibc 2.44 fix, so that commit is gone. freeswitch, sofia_sip (tests pass) and spandsp3 build on x86_64-linux. I haven't rerun nixpkgs-review on this push yet.
