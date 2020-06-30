From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Tue, 30 Jun 2020 06:55:16 +0000
Message-ID: <79391.c651585665@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-651585665
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a glance at the [stable 2.31 branch](https://sourceware.org/git/?p=glibc.git;a=shortlog;h=refs/heads/release/2.31/master) ([NEWS](https://sourceware.org/git/?p=glibc.git;a=blob;f=NEWS;hb=refs/heads/release/2.31/master)).  First of all, the `./2.30-cve-2020-1752.patch` is still needed (you haven't deleted the file... maybe a rebasing conflict), and [CVE-2020-10029](https://sourceware.org/git/?p=glibc.git;a=commit;h=9f997ceca28f0634ad78a1ca95b84265f7801ff4) sounds important to add as well.

Perhaps we could again take the whole stable branch; the main complication there is around bootstrapping, so I used to do that in an ugly way: generate the large diff (all commits together since 2.31) and put that gzipped into nixpkgs.
