From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Wed, 13 Apr 2016 07:19:15 +0000
Message-ID: <14634.c209268177@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-209268177
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it happens more often that we encounter Windows-only "bugs" with Python packages on Nix.  A couple of times I encountered Pandas bugs which are reported upstream as only to happen with Windows.

It seems to happen when searching for unit tests. Since the setuptools upgrade the unittest test runner is quite aggressive with trying to find tests. I've seen before differences in its behavior between the Python versions.

Could you try with `pytest`?

```
buildInputs = with self; [ pytest ];
checkPhase = ''
  py.test
'';
```
