From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astropy: Disable tests
Date: Thu, 19 Sep 2019 08:06:23 +0000
Message-ID: <68687.c533017788@nixpkgs.nixlore.dev>
In-Reply-To: <68687@nixpkgs.nixlore.dev>
References: <68687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68687#issuecomment-533017788
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the tests in `astropy` fails with a Deprecation error from `numpy-1.17`. This has been fixed upstream, but the latest release does not include the fix yet: astropy/astropy#8935

That's another reason to disable the tests for now so we can get astropy and its dependants in 19.9.
