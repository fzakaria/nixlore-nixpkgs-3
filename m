From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build scikit-learn. tests fail.
Date: Sat, 24 Feb 2018 09:39:33 +0000
Message-ID: <35436.c368215531@nixpkgs.nixlore.dev>
In-Reply-To: <35436@nixpkgs.nixlore.dev>
References: <35436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35436#issuecomment-368215531
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, try using `scikitlearn.overridePythonAttrs (oldAttrs: { checkPhase = ""; })` ([manual link](https://nixos.org/nixpkgs/manual/#how-to-override-a-python-package)).

To fix it, possibly we could try updating the upstream version or deleting the test. I've not tested it yet (still building gfortran and numpy for some reason).
