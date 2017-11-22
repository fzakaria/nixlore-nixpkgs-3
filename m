From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_tegra: init
Date: Wed, 22 Nov 2017 13:59:53 +0000
Message-ID: <31452.c346357730@nixpkgs.nixlore.dev>
In-Reply-To: <31452@nixpkgs.nixlore.dev>
References: <31452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31452#issuecomment-346357730
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess BTW, if you do want to test some experimental Tegra stuff, the cpufreq patches for the TX1 landed on the mailing list a few days ago, here's them in a branch: https://github.com/dezgeg/linux/commits/tx1-cpufreq with the corresponding nixpkgs hack: https://github.com/dezgeg/nixpkgs/commit/3c627870c12b1441508f2afe03f7a20cae40d14a.

`openssl speed rsa2048` goes from:
````
Doing 2048 bit private rsa's for 10s: 644 2048 bit private RSA's in 10.02s
Doing 2048 bit public rsa's for 10s: 26876 2048 bit public RSA's in 9.99s
````
to:
````
Doing 2048 bit private rsa's for 10s: 1757 2048 bit private RSA's in 10.00s
Doing 2048 bit public rsa's for 10s: 74352 2048 bit public RSA's in 9.99s
````

Also I keep around a hack patch for the TK1 that boosts the eMMC performance quite a bit: https://github.com/dezgeg/nixpkgs/commit/c97e3efc5156acdd2613f4c97a2d7f5b37a5151f (unfortunately, upstream backed away from enabling the stuff since it breaks suspend-to-RAM sometimes and nobody's looked into fixing that).
