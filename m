From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel hacking on NixOS?
Date: Sat, 16 Apr 2016 14:35:13 +0000
Message-ID: <14721.c210828777@nixpkgs.nixlore.dev>
In-Reply-To: <14721@nixpkgs.nixlore.dev>
References: <14721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14721#issuecomment-210828777
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Module.symvers` comes from the kernel dev package. You need to do something like `make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/drivers/net/ethernet/mellanox modules`

Also no messing with `.config` should be needed with that.

Also, I didn't actually test the above ;)
