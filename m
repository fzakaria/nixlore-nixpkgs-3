From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk[release-17.09]: 2.16.6 -> 2.18.2
Date: Thu, 09 Nov 2017 18:04:35 +0000
Message-ID: <31407.c343239847@nixpkgs.nixlore.dev>
In-Reply-To: <31407@nixpkgs.nixlore.dev>
References: <31407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31407#issuecomment-343239847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, about target branch being **staging-17.09**.  This PR has conflicts wrt. release-17.09.  Perhaps we should first merge it to staging-17.09 or something, so we solve conflicts in this PR already.  (Otherwise it's not completely clear what we're merging.)  Also note that we don't currently have any jobset for staging-17.09, but we can easily create it if 17.09 managers think so. (EDIT: I personally think it's OK now for 17.09 to merge mass rebuilds directly.)

BTW, `libproxy` still refers directly to `webkitgtk216x`, creating an evaluation error.
