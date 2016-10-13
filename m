From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Thu, 13 Oct 2016 15:50:18 +0000
Message-ID: <19508.c253554692@nixpkgs.nixlore.dev>
In-Reply-To: <19508@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#issuecomment-253554692
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg you're welcome. 

There should indeed be a better way, but unfortunately upstream doesn't provide any. Python packaging is quite a mess. People can put whatever code they want in `setup.py`. Therefore, the only way to find out what relations packages have, is to actually build them. This is the approach `pypi2nix` takes. But with extension types you need to override the results, and fixing test suites is still something you need to do yourself (if you're interested in the tests, that is).

As soon as Hydra allows network access during evaluation time, I will further work on https://github.com/NixOS/nixpkgs/pull/16005, which at least reduces the amount of work the packaging requires.
