From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grandalf: init at 0.6
Date: Tue, 22 Jan 2019 02:41:17 +0000
Message-ID: <54403.c456251701@nixpkgs.nixlore.dev>
In-Reply-To: <54403@nixpkgs.nixlore.dev>
References: <54403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54403#issuecomment-456251701
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using fetchFromGithub doesn't appear to change anything unless I change the sha256 hash. Also the sha256 hash is ALOT shorter than the sha256 hashes required by other code. In fact it's 52 characters instead of 64 characters.

That is because it is base32 encoded instead of base16.

> The tests don't run automatically and I need to use a custom checkPhase. Is this is because it wasn't configured by the setup.py? And I don't really see what is the point of the pytest-runner package, is it even being used here?

I think it allows you to invoke tests like `setup.py pytest` and I think most people alias `pytest` to `test` which is what we do default in buildPython*. Your `checkPhase` is fine either way.
