From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python lxml fails to build: ZIP does not support timestamps before 1980
Date: Tue, 24 Sep 2019 20:54:43 +0000
Message-ID: <69374.c534743936@nixpkgs.nixlore.dev>
In-Reply-To: <69374@nixpkgs.nixlore.dev>
References: <69374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69374#issuecomment-534743936
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly relevant:
* https://nixos.org/nixpkgs/manual/#python-setup.py-bdist_wheel-cannot-create-.whl
* #270

> I wonder what does "eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee" mean

It probably comes from `nukeReferences`, which replaces store paths with non-existing path of the same length: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/nuke-references/builder.sh
