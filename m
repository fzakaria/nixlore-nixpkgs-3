From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrome-export: init at 2.0.2
Date: Wed, 19 Jun 2019 16:54:54 +0000
Message-ID: <63371.c503643376@nixpkgs.nixlore.dev>
In-Reply-To: <63371@nixpkgs.nixlore.dev>
References: <63371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63371#issuecomment-503643376
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I’m not sure why that would be needed in this case. The package does not have a `setup.py` and does not depend on any Python modules other than those included with the interpreter itself. I don’t see what would be gained by using `buildPythonApplication` instead of `mkDerivation`—I would still need to manually install the man pages and specify how to run the tests, and I think I would have to explicitly opt out of some other behaviors that this package doesn’t use.
