From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant: Problems connecting to WPA enterprise networks with v2.7
Date: Sun, 19 May 2019 01:36:18 +0000
Message-ID: <56955.c493719547@nixpkgs.nixlore.dev>
In-Reply-To: <56955@nixpkgs.nixlore.dev>
References: <56955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56955#issuecomment-493719547
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this issue on a Raspberry Pi 3 and wpa_supplicant 2.8, also with Broadcom hardware. The above patch no longer applies because some changes to the same lines were made in 2.8. These changes were made by a Broadcom employee, but they don't seem to have fixed the issue.

This problem (along with a slightly different but seemingly related issue with broadcom-wl) has been reported in a number of distributions:
https://bugs.archlinux.org/task/61119
https://bugzilla.redhat.com/show_bug.cgi?id=1665608
more discussion: http://lists.infradead.org/pipermail/hostap/2019-January/039197.html

The only workaround I can find is to use the wext driver instead of nl80211.
