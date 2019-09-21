From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_2, linux_5_3: fixing nondeterminism
Date: Sat, 21 Sep 2019 21:38:20 +0000
Message-ID: <69222.c533832077@nixpkgs.nixlore.dev>
In-Reply-To: <69222@nixpkgs.nixlore.dev>
References: <69222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69222#issuecomment-533832077
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! It would probably be worth it to submit this upstream, I'd think, in the long run; `$SOURCE_DATE_EPOCH` is relatively well established, but I think what we really want to do is make `gen-kheaders` respect `KBUILD_BUILD_TIMESTAMP`, as documented [here](https://github.com/torvalds/linux/blob/04cbfba6208592999d7bfe6609ec01dc3fde73f5/Documentation/kbuild/reproducible-builds.rst#timestamps), if we did that. Luckily we already set `KBUILD_BUILD_TIMESTAMP` in `manual-config.nix` to use `$SOURCE_DATE_EPOCH` directly, so if we did this, it should all work out I think.
