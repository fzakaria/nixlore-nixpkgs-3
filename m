From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename Python package dns to dnspython
Date: Thu, 07 Dec 2017 16:27:57 +0000
Message-ID: <32404.c350020066@nixpkgs.nixlore.dev>
In-Reply-To: <32404@nixpkgs.nixlore.dev>
References: <32404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32404#issuecomment-350020066
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inside `python-packages.nix` we have no support for deprecations. Therefore, the one and only way is:

1. rename attribute from `dns` to `dnspython`
2. add alias `dns = self.dnspython`; along with a date the alias was added
3. search & replace occurrences.
4. remove the alias after the next release
