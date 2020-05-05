From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: tune generic-builder for more parallel build performance
Date: Tue, 05 May 2020 15:03:59 +0000
Message-ID: <86948.r405879391@nixpkgs.nixlore.dev>
In-Reply-To: <86948@nixpkgs.nixlore.dev>
References: <86948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86948#pullrequestreview-405879391
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks sensible to me, but one question:

If it is done at the `ghcWithPackages` level, do/can/will we also have the ability to override it per Haskell package? I am suspecting that there might be certain large packages for which we may need to tune down `-j` or `-A` to not consume too much memory on builders that have less than the casual 3 TB RAM.
