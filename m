From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pybase64: init at 0.2.1
Date: Thu, 08 Feb 2018 10:49:09 +0000
Message-ID: <34589.c364074456@nixpkgs.nixlore.dev>
In-Reply-To: <34589@nixpkgs.nixlore.dev>
References: <34589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34589#issuecomment-364074456
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you elaborate, please?

Security and testing. Give it some thought how these are affected by the use of `pypi2nix`.

> such applicatiojs pin their dependencies explicitly

Which is bad practice. They should not pin on patch level, but unfortunately it is often done. 

> have to patch and test such applications whenever we bump a python library 

That's why most of our packages have tests, so we can see this happen, and we typically see it happen! It just requires maintainers of these packages to actively maintain their package.
