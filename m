From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.jenkins-job-builder: 3.0.1 -> 3.0.2
Date: Tue, 01 Oct 2019 14:36:31 +0000
Message-ID: <70057.c537066585@nixpkgs.nixlore.dev>
In-Reply-To: <70057@nixpkgs.nixlore.dev>
References: <70057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70057#issuecomment-537066585
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto that's not a failure, you can see that it initially calls into setuptools with python2, then tries to load a python3 library. What's going on is that `nix-review` dumps you into an env with all of python dependencies dumped on your PYTHONPATH. You need to do `nix-shell --pure -p "with import ./nixpkgs {}; jenkins-job-builder"` and you should be able to run jenkins-job-builder fine.

Since the application is wrapped, it should be fine in most scenario's. It's unfortunate that the nix-review blindly does this.

I guess another solution would be to unset PYTHONPATH. `export PYTHONPATH=`
