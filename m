From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-19.03] runc: 1.0.0-rc6 -> 1.0.0-rc7
Date: Tue, 09 Apr 2019 18:50:28 +0000
Message-ID: <59227.c481388133@nixpkgs.nixlore.dev>
In-Reply-To: <59227@nixpkgs.nixlore.dev>
References: <59227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59227#issuecomment-481388133
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vdemeester thank you for your contribution. Some coments for future reference:

-  no need to open a separate PR for a simple backport. Just mention on the original PR (for master) that this should be backported to 19.03
- if for some reason you need a PR for a release branch, please base it directly on `release-19.03`. (`staging-19.03` is only used for changes that cause mass rebuilds).
- please use `git cherry-pick -x` for cherry-picking commits from master to another branch so we can track the origin of each change
