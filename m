From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.nevow: fix build, 0.14.2->0.14.3
Date: Wed, 14 Mar 2018 16:02:13 +0000
Message-ID: <36944.c373075901@nixpkgs.nixlore.dev>
In-Reply-To: <36944@nixpkgs.nixlore.dev>
References: <36944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36944#issuecomment-373075901
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See [this hydra log](https://nix-cache.s3.amazonaws.com/log/hxl8shhlrxiypw3hxkgzlx5ghg5acy0v-python2.7-nevow-0.14.2.drv). The error occurs in setting up some javascript-related test case.

Strangely though, nevow wasn't changed since 17.09, and the same expression [builds in 17.09](https://nix-cache.s3.amazonaws.com/log/gwx8h4323fk19hagwjmvlzswqn9pmk2m-python2.7-nevow-0.14.2.drv) without running any tests. So the broken test case may have been there for much longer.

No idea what change triggered the tests to be run now. That's why I propose to disable them.
