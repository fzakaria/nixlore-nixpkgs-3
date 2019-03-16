From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_receiver: remove old versions
Date: Sat, 16 Mar 2019 13:33:16 +0000
Message-ID: <57394.c473530525@nixpkgs.nixlore.dev>
In-Reply-To: <57394@nixpkgs.nixlore.dev>
References: <57394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57394#issuecomment-473530525
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Technically we should also add citrix_receiver_13_6_0, citrix_receiver_13_5_0, and citrix_receiver_13_4_0 if we go down that route. I think maybe throws are fine for renamed attributes but not required for version specific attributes?

I agree with @Infinisil here: we provide a proper error message now and I'd drop the attribute before the 19.09 branchoff. Then we need to package a newer Citrix version (which is not released yet) and deprecate 13.10 (which will be EOLed in december 2019).

IMHO this is just a helper to avoid confusion when updating, those attributes shouldn't stay here forever.

> Since—at the moment—there are no issues with using the latest version (at least for my use cases), I don't have an objection to deleting the old ones.

Same here, using 13.10 for a while now for my work, I didn't experience severe problems that were caused by the receiver.

If we had known issues with several receiver versions I'd totally agree with you, but for now I guess we should simply drop all versions that are about to be EOLed.

> Finally, unless you have many different sets of certs that you wrap Citrix with, wouldn't it be simpler to pass your extraCerts argument to the main Citrix package to avoid the cognitive overhead of the wrapper for anyone looking at the package?

I though keeping extra wrapping logic separated from the actual package is better and seems to be a common patter in `nixpkgs` (although `citrix_receiver` doesn't take long to rebuild). But IMHO that should be discussed as part of a different PR.
