From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2p: init at 0.7.0
Date: Sat, 18 Jan 2020 17:20:30 +0000
Message-ID: <77981.rc368237891@nixpkgs.nixlore.dev>
In-Reply-To: <77981.patch.7e8804127125@nixpkgs.nixlore.dev>
References: <77981@nixpkgs.nixlore.dev> <77981.patch.7e8804127125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77981#discussion_r368237891
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "aria2p";
> +  version = "0.7.0";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0aaricdj4kvd08m5a8f1bjlcndfdsac3mc0wain8fg0m2djsx2pq";
> +  };

pypi doesn't distribute tests, please checkout from github

```
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
/nix/store/lx6h0y623g9010fhzj1k1kq1y5jgikqn-python3.7-aria2p-0.7.0
```
