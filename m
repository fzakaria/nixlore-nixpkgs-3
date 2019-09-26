From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Thu, 26 Sep 2019 00:47:58 +0000
Message-ID: <53416.r293432647@nixpkgs.nixlore.dev>
In-Reply-To: <53416@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#pullrequestreview-293432647
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* `pythonPackages.channels-redis`

Please add
```
disabled = pythonOlder "3.6";
```
for https://github.com/django/channels_redis/blob/c436cca4fccd0d2cf02b4faac7d0927710b3c7f1/setup.py#L32

Possibly also setup tests
* https://github.com/django/channels_redis/blob/master/setup.py#L13
which use `pytest`.

Additionally, I'm thinking there might be some confusion on what `django` is being used in the python modules. `django` in the python package set will always be the python module, where perhaps there's a requirement for `pkgs.django`?

Other than that, see my fixup commits for correct whitespace when I've corrected it.
