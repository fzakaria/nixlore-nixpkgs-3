From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing pip in virtual env when using venv module from python3.withPackages
Date: Wed, 22 Apr 2020 17:01:41 +0000
Message-ID: <79702.c617905798@nixpkgs.nixlore.dev>
In-Reply-To: <79702@nixpkgs.nixlore.dev>
References: <79702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79702#issuecomment-617905798
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When possible, I recommend *not* using `virtualenv` but `venv`, which is part of the standard library in Python 3. No need to create a `python.withPackages` then. This won't work well if you want to use Nixpkgs Python packages as input, but that's anyway not recommended.
