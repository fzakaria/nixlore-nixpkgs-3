From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip2nix: package needs an older version of pip
Date: Tue, 10 Jul 2018 14:12:18 +0000
Message-ID: <43275.c403836987@nixpkgs.nixlore.dev>
In-Reply-To: <43275@nixpkgs.nixlore.dev>
References: <43275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43275#issuecomment-403836987
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is in these two lines (I am new to nix syntax, but I guess I right understand): [line37](https://github.com/johbo/pip2nix/blob/51e6fdae34d0e8ded9efeef7a8601730249687a6/default.nix#L37) [line45](https://github.com/johbo/pip2nix/blob/51e6fdae34d0e8ded9efeef7a8601730249687a6/default.nix#L45).

As far as I get it we explicitly declare an external dependency on pip (certainly for fetching python packages for building ourselves), but we say that we take it [pip] from _basePythonPackages_, which in turn is _python36Packages_ [line7](https://github.com/johbo/pip2nix/blob/51e6fdae34d0e8ded9efeef7a8601730249687a6/default.nix#L7) and [line2](https://github.com/johbo/pip2nix/blob/51e6fdae34d0e8ded9efeef7a8601730249687a6/default.nix#L2 ).

Thus at first we install pip-10 from _python36Packages_. Then we install the project dependencies using it. After that we bump into a pip==9.0.1, which we want to install too. Finally we are trying to do it and ooops! We have not enough permission to downgrade pip, since I guess we will just execute `pip install pip==9.0.1` without `--user` or whatever.

So now we have got a question. How can we build a project, which requires an old pip as a dependency, using nix if we cannot override the installed pip by default?
