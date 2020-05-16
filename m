From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix cross compilation
Date: Sat, 16 May 2020 08:11:23 +0000
Message-ID: <51268.c629607345@nixpkgs.nixlore.dev>
In-Reply-To: <51268@nixpkgs.nixlore.dev>
References: <51268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51268#issuecomment-629607345
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why, but as of today. This:

```
nix-build --arg crossSystem '{ system = "aarch64-linux"; }' -A texinfoInteractive
```

Doesn't fail, as well as:

```
nix-build -A pkgsCross.aarch64-multiplatform.texinfoInteractive
```

So I'm closing also because this PR is ancient.
