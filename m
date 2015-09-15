From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages multiprocessing: remove package
Date: Tue, 15 Sep 2015 13:32:25 +0000
Message-ID: <9873.c140394561@nixpkgs.nixlore.dev>
In-Reply-To: <9873@nixpkgs.nixlore.dev>
References: <9873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9873#issuecomment-140394561
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `multiprocessing` derivation can be built successfully for Python 2.7,
and the `inginious` derivation succeeded for Python 2.7. `inginious` was
not built for Python 3.4 by Hydra because at least one of its dependencies,
`web`, is disabled for Python 3. However, since `multiprocessing` wasn't
disabled for any Python version, Hydra tries to build multiprocessing for
Python 3, which fails as you could see.
