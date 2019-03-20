From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: Try to use build with Qt5
Date: Wed, 20 Mar 2019 13:48:28 +0000
Message-ID: <57950.c474836718@nixpkgs.nixlore.dev>
In-Reply-To: <57950@nixpkgs.nixlore.dev>
References: <57950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57950#issuecomment-474836718
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I can build octave from your PR.

And, as for many qt5 applications, I need to intsall it properly before I can run it:

```bash
$ git checkout pr/57950
$ nix-build -A octaveFull
[…]
$ ./result/bin/octave
[1]    3887 abort      ./result/bin/octave
$ octave
command not found: ocatve
$ nix-env -i ./result
$ octave --gui
[octave gui launched here]
```
