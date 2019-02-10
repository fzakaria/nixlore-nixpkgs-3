From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python doc: update virtualenv section
Date: Sun, 10 Feb 2019 08:41:12 +0000
Message-ID: <55265.c462114330@nixpkgs.nixlore.dev>
In-Reply-To: <55265@nixpkgs.nixlore.dev>
References: <55265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55265#issuecomment-462114330
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is OK to have it in the manual, if we mention the limitations of it,
i.e. mention the problems with GC. It is also possible to use some packages from the nix store (numpy, pyqt) if one using `--system-site-packages`. The GC problem can be also worked around by using a persistent GC root https://github.com/direnv/direnv/wiki/Nix#persistent-shell

I even think we still need this option because using nixpkgs python package sets limits one to the versions given by nixpkgs. These are likely to be not compatible with whatever a different project is working on. Also we https://github.com/garbas/pypi2nix it forces one to create your own list of overrides for every package
that needs manual intervention, which can become painful for more complex projects (also it would try to rebuild it everytime from the start after an error).
Also the nix workflow does not allow you to have editable dependencies, which are sometimes necessary if you want to fix stuff in other packages or just add a breakpoint to the source code.
