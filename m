From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod-blacklist-ubuntu: Fix typo from commit "do not blacklist i2c_i801"
Date: Tue, 03 Jul 2018 07:23:50 +0000
Message-ID: <42787.c402039009@nixpkgs.nixlore.dev>
In-Reply-To: <42787@nixpkgs.nixlore.dev>
References: <42787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42787#issuecomment-402039009
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the original commit was a mistake (in addition to the typo) as ```i2c_i801``` is loading correctly for me despite being blacklisted:

```
peter@mildred:~ $ grep i801 /etc/modprobe.d/ubuntu.conf                                                                                                                              ~
blacklist i2c_i801
peter@mildred:~ $ lsmod | grep i801                                                                                                                                                  ~
i2c_i801               32768  0
i2c_core               73728  9 videodev,i2c_hid,drm_kms_helper,i2c_algo_bit,i2c_i801,i915,psmouse,i2c_dev,drm
```

Strange...
