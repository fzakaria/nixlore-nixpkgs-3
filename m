From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 13:56:04 +0000
Message-ID: <17749.c240109162@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240109162
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

invoking `pytest` in a checkPhase already fails

edit: that's because in the `installPhase` we append to `PYTHONPATH` but by using `--set` the modules that need to be tested during the  `installCheckPhase` cannot be found. 

I think we need to separate building and installing into two derivations, with the wheel a `buildInput` to the other, and that when tests are enabled we build an `env` with a first installation of the wheel.
