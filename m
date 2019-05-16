From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20190324 -> 20190515
Date: Thu, 16 May 2019 11:17:12 +0000
Message-ID: <61555.c493026127@nixpkgs.nixlore.dev>
In-Reply-To: <61555@nixpkgs.nixlore.dev>
References: <61555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61555#issuecomment-493026127
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill great, thanks for testing the musl build, I was also about to do that without systemd. We should maybe also make an upstream PR for that as systemd isn't really required (it's only checked to determine whether systemd units should be installed or not). Could be something like this (but IIRC that patch was only for our use-case and needs to be generalized first):
https://github.com/NixOS/nixpkgs/blob/3b079fdf77b7ce8953a22477086ec8d25473deaa/pkgs/os-specific/linux/iputils/use-systemd.patch

**Edit**: BTW, I submitted a modified version of the new patch and a few additional patches upstream: https://github.com/iputils/iputils/pull/178. We could use one of them to drop `libcap` from `nativeBuildInputs` , but personally, I'd wait for the next release as it's required for `buildInputs` anyway.
