From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grandalf: init at 0.6
Date: Mon, 21 Jan 2019 05:55:11 +0000
Message-ID: <54403.r194452601@nixpkgs.nixlore.dev>
In-Reply-To: <54403@nixpkgs.nixlore.dev>
References: <54403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54403#pullrequestreview-194452601
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This issue with `pytestrunner` being a requirement for the setup script has been discussed by another maintainer here https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245966390

The concensus that came from is we should patch `pytestrunner` out of `setup_requires` and into `test_require`.

If we were to do `doCheck = false` the `checkInputs` wouldn't then be added to `nativeBuildInputs` thusly breaking the build.

Furthermore, you should switch to using `fetchFromGitHub` to get the tests.
