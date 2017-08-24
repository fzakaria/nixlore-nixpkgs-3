From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow1.3 dependencies
Date: Thu, 24 Aug 2017 11:59:07 +0000
Message-ID: <28530.c324614946@nixpkgs.nixlore.dev>
In-Reply-To: <28530@nixpkgs.nixlore.dev>
References: <28530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28530#issuecomment-324614946
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, this branch does not add tensorflow 1.3 itself because of a circular dependency between tensorflow and tensorflow_tensorboard.

Reviewers: please advise as how to deal with such a circular dependency between python packages. The manual https://nixos.org/nixpkgs/manual/#how-to-solve-circular-dependencies prescribe to override the packages to remove the offending dependency however it is silent on how this should be done.

> Are they build from source or are you installing binary wheels?

In case of the former, it typically means overriding the `install_requires` that is passed to `setup()` in `setup.py`. In case of the latter there is no solution, as far as I know.
