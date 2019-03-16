From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_receiver: remove old versions
Date: Sat, 16 Mar 2019 12:59:50 +0000
Message-ID: <57394.c473528165@nixpkgs.nixlore.dev>
In-Reply-To: <57394@nixpkgs.nixlore.dev>
References: <57394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57394#issuecomment-473528165
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks fine to me @Ma27.

@Infinisil, I worry this policy of adding `throw`s for every old version is going to create clutter in `all-packages.nix`. Technically we should also add `citrix_receiver_13_6_0`, `citrix_receiver_13_5_0`, and `citrix_receiver_13_4_0` if we go down that route. I think maybe `throw`s are fine for renamed attributes but not required for version specific attributes?

For what it's worth, keeping old versions had nothing to do with Citrix's EOL schedule. Rather it was to work around bugs that they would introduce and not fix for multiple versions. For instance, I had no way to connect to my work desktop between 13.5 and 13.9 due to this bug: https://discussions.citrix.com/topic/385459-ssl-error-with-135-works-with-134/page-2#entry1977735

Since—at the moment—there are no issues with using the latest version (at least for my use cases), I don't have an objection to deleting the old ones.

Finally, unless you have many different sets of certs that you wrap Citrix with, wouldn't it be simpler to pass your `extraCerts` argument to the main Citrix package to avoid the cognitive overhead of the wrapper for anyone looking at the package?
