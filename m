From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astropy: Disable tests
Date: Fri, 13 Sep 2019 17:32:16 +0000
Message-ID: <68687.c531325217@nixpkgs.nixlore.dev>
In-Reply-To: <68687@nixpkgs.nixlore.dev>
References: <68687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68687#issuecomment-531325217
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of them are failing due to pytest5, I took a look at them as well. Generally these are from using `pytest.raise(..) as exc:` then it will fail because `exc` is no longer able to coerced into a string... instead it needs to be `exc.value`.
see https://github.com/mvantellingen/python-zeep/pull/1006 for an example
