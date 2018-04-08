From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mktemp from coreutils doesn't work on darwin
Date: Sun, 08 Apr 2018 00:47:44 +0000
Message-ID: <38578.c379509887@nixpkgs.nixlore.dev>
In-Reply-To: <38578@nixpkgs.nixlore.dev>
References: <38578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38578#issuecomment-379509887
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a particular script that does this? AFAIK this is just the standard GNU behavior of the template flag. You can just add 8 X's to get the same as in BSD mktemp:

```
nix-shell --packages coreutils --run "which mktemp && mktemp -d -t foo.XXXXXXXX"
```
