From: "dgarzon" <dgarzon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipenv: add virualenv to propagatedBuildInputs.
Date: Mon, 22 Apr 2019 20:50:33 +0000
Message-ID: <60045.c485547849@nixpkgs.nixlore.dev>
In-Reply-To: <60045@nixpkgs.nixlore.dev>
References: <60045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60045#issuecomment-485547849
X-GitHub-Login: dgarzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though `pew` has `virtualenv` as a `propagatedBuildInputs`, `virtualenv` is not being propagated to `pipenv`. This leads to: `No module named virtualenv` when running the following commands on `nixos-19.03 (sha256:164g1qg2yp9w5a8klfxpw29xjslbxxz6q4v5d0zsxx6rsf04dzgy)`:

```
pipenv --python 3.7.3
pipenv lock
pypenv sync
```
