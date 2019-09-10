From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pefile: init at 2019.4.18
Date: Tue, 10 Sep 2019 21:49:31 +0000
Message-ID: <68424.c530134156@nixpkgs.nixlore.dev>
In-Reply-To: <68424@nixpkgs.nixlore.dev>
References: <68424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68424#issuecomment-530134156
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are not present in the tarball fetched from PyPI.
However, when pulling from GitHub, some target binaries are not available:  [see pefile/issues#82](https://github.com/erocarrera/pefile/issues/82#issuecomment-192018385) .

According to [another comment on pefile/issues#171](https://github.com/erocarrera/pefile/issues/171#issuecomment-298948927), there exists a repo, with binaries availables, and a battery of tests for `pefile`: [viper-framework/pefile-tests](https://github.com/viper-framework/pefile-tests) .

I briefly tried using `fetchFromGitHub` to get the content to use in `checkPhase`, without much success.
Any guidance in how we could make use of this other repo to test this package?

Thanks!
