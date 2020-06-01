From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Mon, 01 Jun 2020 18:01:10 +0000
Message-ID: <88012.c637017229@nixpkgs.nixlore.dev>
In-Reply-To: <88012@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#issuecomment-637017229
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you may all have noticed, I'm regularly doing those, I am still a beginner ;)

No problem, we all started somewhere. :slightly_smiling_face: 

Can you try to test your changes locally first before you commit them? This page here has some good information on how to achieve that: https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages#How_to_install_from_the_local_repository

```sh
cd /path/to/your/nixpkgs/clone
git checkout your-branch
vi someFile.nix
nix-build . -A webbrowser 2>&1 | tee webbrowser.log
./result/bin/webbrowser
```
is my usual workflow for testing build changes. Prolly not the best one out there but it's a start.
