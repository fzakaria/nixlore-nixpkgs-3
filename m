From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.vcard: init at 0.13.0
Date: Wed, 21 Aug 2019 07:08:21 +0000
Message-ID: <66738.c523327446@nixpkgs.nixlore.dev>
In-Reply-To: <66738@nixpkgs.nixlore.dev>
References: <66738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66738#issuecomment-523327446
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is used as a library the expresssion needs to be moved under `python-modules/`. In that case also explicitly list all dependencies as arguments, instead of passing in `python3Packages`. Currently you are mixing both the package set and dependencies and that should especially be avoided.

@FRidh Thank you for reviewing! Can you please check my changes? This is my first Nix package, and I don't even know what constitutes the "package set" and how it differs from the "dependencies". I thought `propagatedBuildInputs` + `src` constituted the dependencies, is that correct?

This package is meant to be used both as a command line tool (in fact that's the only way I use it myself), but it's also been made to work as a library. I've tried to make that work, but I'm not sure this is the right way of going about it. The documentation seems to focus on doing either one or the other, not both.

Edit: ping?
