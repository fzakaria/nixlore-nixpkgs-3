From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-{web,desktop}: make reproducible
Date: Thu, 24 Dec 2026 02:28:47 +0000
Message-ID: <606749.c8017615614@nixpkgs.nixlore.dev>
In-Reply-To: <606749@nixpkgs.nixlore.dev>
References: <606749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606749#issuecomment-8017615614
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## x86_64-linux

```
$ nix build .#gomuks-web && nix build .#gomuks-web --rebuild && echo $?
0
$ nix build .#gomuks-desktop && nix build .#gomuks-desktop --rebuild && echo $?
0
```

## aarch64-darwin

```
% nix build .#gomuks-web && nix build .#gomuks-web --rebuild && echo $?
0
% nix build .#gomuks-desktop && nix build .#gomuks-desktop --rebuild && echo $?
0
```
