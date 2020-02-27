From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperopt: init at 0.2.2
Date: Thu, 27 Feb 2020 22:08:46 +0000
Message-ID: <74783.c592201990@nixpkgs.nixlore.dev>
In-Reply-To: <74783@nixpkgs.nixlore.dev>
References: <74783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74783#issuecomment-592201990
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FileNotFound issue can be resolved by fetching from GitHub instead of pypy:

```nix
src = fetchFromGitHub {
  owner = "hyperopt";
  repo = "hyperopt";
  rev = version;
  sha256 = "1x9nasjlck408f86bvb23vy31py1rjcy9bjqicy30bclrdbmh6x9";
};
```

which is weird since it seems like they should be distributing that file over pypi. That gives the next test failure however, which is due to a newer numpy version and some numerical instability:

https://github.com/hyperopt/hyperopt/issues/315

Other relevant issues:
- https://github.com/hyperopt/hyperopt/issues/354
- https://github.com/hyperopt/hyperopt/issues/350

And unfortunately this is not meregable with the networkx pin, since we cannot use multiple versions of networks in parallel.
