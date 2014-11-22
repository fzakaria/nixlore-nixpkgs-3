From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nvidia drivers update
Date: Sat, 22 Nov 2014 11:21:25 +0000
Message-ID: <5070.c64077141@nixpkgs.nixlore.dev>
In-Reply-To: <5070@nixpkgs.nixlore.dev>
References: <5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5070#issuecomment-64077141
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, from the release announcements it seems that support for new HW is the only really significant difference (at least in current releases); and ATM the long-lived branch has more of the newer GPUs in the list, presumably just because the release is newer.

For a policy on master/unstable I therefore suggest to always use the _newest_ stable release (regardless of long/short). For release branches the long-lived branch seems a better option, as it should be less buggy.

Personally, I wouldn't give choice until we have some person that wants to use the choice (i.e. I would keep just one attribute and *.nix file). Reasons: release branches are likely to be unsuitable for very new HW due to other older packages, too. On the other hand, on master/unstable the packages are expected to be newest "stable" from upstream.
