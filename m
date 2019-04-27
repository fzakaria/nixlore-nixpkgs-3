From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: manim
Date: Sat, 27 Apr 2019 06:35:36 +0000
Message-ID: <60284.c487260240@nixpkgs.nixlore.dev>
In-Reply-To: <60284@nixpkgs.nixlore.dev>
References: <60284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60284#issuecomment-487260240
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not trivial... I'm trying.
They don't have a `setup.py` and it tries to write to the installation location, which is not possible in the nix-store.

In the meantime you can get a nix-shell with the dependencies like this:
`nix-shell -p cairo sox ffmpeg xdg_utils "python3.withPackages(ps: with ps; [ colour opencv numpy pillow progressbar scipy tqdm pycairo pydub ])"`
