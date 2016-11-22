From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python bindings should be in a separate output
Date: Tue, 22 Nov 2016 08:20:04 +0000
Message-ID: <20516.c262175669@nixpkgs.nixlore.dev>
In-Reply-To: <20516@nixpkgs.nixlore.dev>
References: <20516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20516#issuecomment-262175669
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in `python-packages.nix` the `python2` that is passed could be a `python3`, but because the packages are not compatible with python3 an exception is raised. I think we should use the pythonPackages.package versions if the bindings are required, since that will prevent mixing python2 and python3 packages as is happening I think with the python3 branch (again).

Note  I made a small error in the case of libxml2, this example is perhaps better
https://github.com/NixOS/nixpkgs/commit/dbdda729a088bebf7a1062b1a426cf66ca9ef77b
