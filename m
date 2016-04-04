From: "reltuk" <reltuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Mon, 04 Apr 2016 23:27:28 +0000
Message-ID: <14454.c205539755@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205539755
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When/how does it fail? The following works flawlessly for me:
```
cd /home/aaron
mkdir clean
cd clean
NIX_PATH=nixpkgs=/home/aaron/nixpkgs nix-build '<nixpkgs>' -A gradle
./result/bin/gradle -g .
```
The nixpkgs checkout is at 95afec55a2cdecec937d13bde49b9fe11ce02929.

Are you certain you don't have an old extracted libnative-platform.so in `~/.gradle/native/19/linux-amd64/libnative-platform.so` (or similar)?
