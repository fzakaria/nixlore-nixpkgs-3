From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitlbee does not build
Date: Tue, 19 Nov 2019 12:47:49 +0000
Message-ID: <73747.c555492581@nixpkgs.nixlore.dev>
In-Reply-To: <73747@nixpkgs.nixlore.dev>
References: <73747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73747#issuecomment-555492581
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting pointed me to the following commit. It seems like START_TEST changed a bit and use without creating a block to contain the unit-test code stopped working.
```
738fdb49830feb3e0594c053970b1e08ab45ffb1 is the first bad commit
commit 738fdb49830feb3e0594c053970b1e08ab45ffb1
Author: R. RyanTM <ryantm-bot@ryantm.com>
Date:   Fri Nov 1 12:33:14 2019 -0700

    check: 0.12.0 -> 0.13.0
```
Looks like it was done in this commit in libcheck: https://github.com/libcheck/check/commit/3987c1d906ee68e0a6a5fd7888d88e0873f914d9
