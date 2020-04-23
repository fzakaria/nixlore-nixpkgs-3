From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Thu, 23 Apr 2020 13:48:10 +0000
Message-ID: <84117.c618404041@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-618404041
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into using more libraries from nixpkgs, i found we can use `lz4`, `zstd`, `libopus`, `openssl`, and `libzip`. (Note that `fmt` won't work until #84771 is merged, yuzu requires version 6.2.0 or higher.)

I'll wait till yuzu-emu/yuzu/issues/3754 is fixed, update the git rev, include those libraries, and switch to `fetchFromGitHub`. (Not sure if i should wait for #84771 to be merged?)
