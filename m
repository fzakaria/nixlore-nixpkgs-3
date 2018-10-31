From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyzmq: use zeromq4
Date: Wed, 31 Oct 2018 16:28:37 +0000
Message-ID: <49533.c434755063@nixpkgs.nixlore.dev>
In-Reply-To: <49533@nixpkgs.nixlore.dev>
References: <49533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49533#issuecomment-434755063
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failure is a [regression](https://hydra.nixos.org/job/nixpkgs/trunk/python36Packages.pyzmq.x86_64-darwin). `zmq.error.ZMQError: Address already in use` reads a bit like it may be a transient sandboxing issue though. Lets retry

@GrahamcOfBorg build python3.pkgs.pyzmq
