From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.tsun doesn't start up
Date: Mon, 18 May 2020 15:00:42 +0000
Message-ID: <88046.c630241124@nixpkgs.nixlore.dev>
In-Reply-To: <88046@nixpkgs.nixlore.dev>
References: <88046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88046#issuecomment-630241124
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how to fix this as it is not a dependency of the tsun package, it is defined as a peer dependency and this expression is generated from a simple JSON file. Of course it should be fixable with overriding and specifying typescript as a dependency, but I don't see any other packages that have these kind of overrides, thus I am not sure how to do it for node packages. I know some other generated packages have some overrides that adds missing dependencies/applies patches and things like that.

For now you should be able to include both packages (typescript and tsun) to get it to work.
