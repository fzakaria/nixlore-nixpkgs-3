From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest_3: fix build
Date: Mon, 08 Jul 2019 14:09:24 +0000
Message-ID: <64445.r258927788@nixpkgs.nixlore.dev>
In-Reply-To: <64445@nixpkgs.nixlore.dev>
References: <64445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64445#pullrequestreview-258927788
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We don't override modules within the Python package set because it can lead to conflicting versions. Instead, we should likely set the package set wide version to 0.8.1 in case of Python 2.
