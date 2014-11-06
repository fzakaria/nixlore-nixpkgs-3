From: "Kehlyos" <Kehlyos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -i python2 python3 failed due to bin/2to3
Date: Thu, 06 Nov 2014 17:58:24 +0000
Message-ID: <4860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4860
X-GitHub-Login: Kehlyos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3 was not building, I tried and got
http://pastebin.com/eFHRcbJQ ,
I tried changing priority of python2 to keep true thinking it was a problem of cohabitation between python2 and 3 but i did not work.
Got on IRC and MichaelRaskin suggested:
nix-build '<nixpkgs>' -A python3 -o python3; export PATH="$PWD/python3/bin:$PATH"
and it worked for me.

It was suggested that I putted the issue here so i did, and it might help someone with the same issue, we a ll google around...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4860
