From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grandalf: init at 0.6
Date: Tue, 22 Jan 2019 02:12:22 +0000
Message-ID: <54403.c456247040@nixpkgs.nixlore.dev>
In-Reply-To: <54403@nixpkgs.nixlore.dev>
References: <54403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54403#issuecomment-456247040
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is done, and the tests work. I have 2 weird things that I'm confused about here though.

1. Using `fetchFromGithub` doesn't appear to change anything unless I change the `sha256` hash. Also the sha256 hash is ALOT shorter than the sha256 hashes required by other code. In fact it's 52 characters instead of 64 characters.
2. The tests don't run automatically and I need to use a custom `checkPhase`. Is this is because it wasn't configured by the `setup.py`? And I don't really see what is the point of the `pytest-runner` package, is it even being used here?
