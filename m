From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuronpy python: init at 0.1.6
Date: Sat, 19 Mar 2016 19:24:51 +0000
Message-ID: <14041.c198774093@nixpkgs.nixlore.dev>
In-Reply-To: <14041@nixpkgs.nixlore.dev>
References: <14041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14041#issuecomment-198774093
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nico202 ,

Thanks for contributing. First though, I recommend you turn on the sandboxing/chroot since it helps identify packaging issues.

I checked the `setup.py` of the archive. It doesn't mention any dependencies, however, when I check some of the modules that are included in the archive, then it's clear it does depend on `numpy`, `matplotlib`, and possibly other packages.

This package will not function properly without adding those dependencies to `propagatedBuildInputs`. Therefore, please add all dependencies. Furthermore, because no tests are included in the archive, add
`doCheck = false;` along with a note why the tests were disabled (in this case, because no tests are included).
