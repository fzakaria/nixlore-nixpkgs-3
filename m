From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fixed-output derivation produced path XXX instead of the expected hash YYY for fetchFromGithub
Date: Fri, 01 Jun 2018 23:54:22 +0000
Message-ID: <41374.c394037914@nixpkgs.nixlore.dev>
In-Reply-To: <41374@nixpkgs.nixlore.dev>
References: <41374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41374#issuecomment-394037914
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might have updated rev without updating `sha256`, and then either GCed Nix cache or update Nixpkgs to the version of `fetchFromGithub` that downloads into the source directory

@orivej I still don't understand 100% how either of these approaches can associate a wrong hash with what was downloaded before.

If the steps are as follows:

1. Originally write that `.nix` file; write correct `sha256 = 123` and `rev = a`
2. Update to `rev = b` but forget to update `sha256`

then I think what happens is that nix doesn't do anything and just reuses the sha you already have. Or is that not correct and it actually associates `rev=b` with the wrong hash `123`?

I'm not clear on how exactly that works or how to guarantee it cannot happen.
