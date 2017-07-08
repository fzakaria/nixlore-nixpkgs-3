From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swap: extend randomEncryption to plainOpen and ability to select cipher
Date: Sat, 08 Jul 2017 06:10:14 +0000
Message-ID: <25999.c313837047@nixpkgs.nixlore.dev>
In-Reply-To: <25999@nixpkgs.nixlore.dev>
References: <25999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25999#issuecomment-313837047
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR's version is a step in the right direction over what there is now, but my understanding is that assertions could be added to make it a true module. E.g. it's now possible to use a cipher like "wrongcipher". 

Additionally, I think operations involving devices are pretty scary to begin with, so why don't we just use swapfiles, which are not meaningfully slower, as a default. See https://serverfault.com/a/277842.

I am fine with optimized paths, but there aren't even tests for this. So, why should anyone trust you aren't bricking people's machines? (Even if it is 100% correct now, perhaps some other person comes along later and breaks it, causing yourself data-loss, just because you didn't write a test).

Speaking of tests, are the tests actually run somewhere with public output?
