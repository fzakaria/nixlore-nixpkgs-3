From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Thu, 20 Dec 2018 00:30:55 +0000
Message-ID: <44047.c448807044@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-448807044
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, my shell session looked something like this:
```
git checkout master
nix-build -A heaptrack
./result/bin/heaptrack_gui  # saw that it worked, realized it was because of my profile; figured it's time to bust out nix-shell --pure instead
nix-shell --pure -p heaptrack
heaptrack_gui  # saw it fail

git checkout <your feature branch>
nix-build -A heaptrack
# waited a very, very, very long time for recompilation of everything
nix-shell --pure -p heaptrack
heaptrack_gui  # saw it still fail, assumed I was using your heaptrack when I must've been using master's!
```
I didn't know about that inconsistency between `nix-build` and `nix-shell`; thanks for the tip!  When I run the command with the appropriate `-I` flag as you've posted it succeeds for me too.
