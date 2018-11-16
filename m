From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: fix file dialog crash
Date: Fri, 16 Nov 2018 15:48:45 +0000
Message-ID: <50450.c439435546@nixpkgs.nixlore.dev>
In-Reply-To: <50450@nixpkgs.nixlore.dev>
References: <50450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50450#issuecomment-439435546
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This symlink is broken for me:

```
$ ls -la /nix/store/ibhnf66bx7z3vqc223j9yg0b9mx2x7q3-brave/bin/.brave-wrapped
lrwxrwxrwx 1 root root 83 Jan  1  1970 /nix/store/ibhnf66bx7z3vqc223j9yg0b9mx2x7q3-brave/bin/.brave-wrapped -> /nix/store/ibhnf66bx7z3vqc223j9yg0b9mx2x7q3-brave/opt/brave.com/brave/brave-browser
```

There is a brave binary in there 

```
$ ls -la /nix/store/ibhnf66bx7z3vqc223j9yg0b9mx2x7q3-brave/opt/brave.com/brave/
total 79954
dr-xr-xr-x 3 root root         4 Jan  1  1970 .
dr-xr-xr-x 3 root root         3 Jan  1  1970 ..
dr-xr-xr-x 2 root root         4 Jan  1  1970 MEIPreload
-r-xr-xr-x 1 root root 156069464 Jan  1  1970 brave
```
