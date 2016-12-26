From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxMac: fixed main compile on 10.6
Date: Mon, 26 Dec 2016 22:11:10 +0000
Message-ID: <21410.c269245087@nixpkgs.nixlore.dev>
In-Reply-To: <21410@nixpkgs.nixlore.dev>
References: <21410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21410#issuecomment-269245087
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 , the build will still fail: the OS X system framework required to build the package is 10.6. The maintainers don't have plans for updating it anytime soon, so for now, the general recommendation people have been making is to download the .framework and pass it as an argument to the configure stage. We *could* do this, but it'd require we install a 10.6 framework anytime someone wants to use this package.
