From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.7.0 -> 1.8.1
Date: Sun, 01 Dec 2019 17:19:02 +0000
Message-ID: <60826.c560133391@nixpkgs.nixlore.dev>
In-Reply-To: <60826@nixpkgs.nixlore.dev>
References: <60826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60826#issuecomment-560133391
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it clear whether there is a released version with the fix, or do distros only apply patches so far?
>
> Patches.

No I meant a current version, independent of the backport.

I'm collecting it here:

| CVE | Debian patch | upstream commit | in upstream release |
| --- | --- | --- | --- |
| CVE-2019-9232 | https://salsa.debian.org/multimedia-team/libvpx/blob/7d60c930a4c3ab89fca0951136926c8107803797/debian/patches/CVE-2019-9232.patch | https://github.com/webmproject/libvpx/commit/46e17f0cb4 - Fix OOB memory access on fuzzed data  | `v1.8.0` |
| CVE-2019-9325 | https://security-tracker.debian.org/tracker/CVE-2019-9325 says it's fixed by the commit in the next cell | https://github.com/webmproject/libvpx/commit/0681cff1ad36b3ef8ec242f59b5a6c4234ccfb88 - vp9: fix OOB read in decoder_peek_si_internal | `v1.8.0` |
| CVE-2019-9433 | https://salsa.debian.org/multimedia-team/libvpx/blob/7d60c930a4c3ab89fca0951136926c8107803797/debian/patches/CVE-2019-9433.patch -- https://security-tracker.debian.org/tracker/CVE-2019-9433 says it's fixed by the commit in the next cell | https://github.com/webmproject/libvpx/commit/52add5896661d186dec284ed646a4b33b607d2c7 - VP8: Fix use-after-free in postproc | `v1.8.0` |
| CVE-2019-9371 | https://security-tracker.debian.org/tracker/CVE-2019-9371 says it's fixed by the two commits in the next cell | https://github.com/webmproject/libvpx/commit/34d54b04e98dd0bac32e9aab0fbda0bf501bc742 -  update libwebm to libwebm-1.0.0.27-358-gdbf1d10 and https://github.com/webmproject/libvpx/commit/f00890eecdf8365ea125ac16769a83aa6b68792d - update libwebm to libwebm-1.0.0.27-352-g6ab9fcf | `v1.8.1` |

Patches from https://github.com/NixOS/nixpkgs/pull/74751/files that I couldn't associate with which CVE they fix:

* none any more, table complete
