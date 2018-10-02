From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap tools broken on macOS 10.14 Mojave - fork() issue
Date: Tue, 02 Oct 2018 17:13:51 +0000
Message-ID: <44160.c426355846@nixpkgs.nixlore.dev>
In-Reply-To: <44160@nixpkgs.nixlore.dev>
References: <44160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44160#issuecomment-426355846
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to put ```OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES``` here:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix#L30

I haven't tried to reproduce this, but it will definitely be bad once Hydra machines are updated. I'm not sure what version they are on now so we may have a while before it becomes a problem.

I wonder why this safety check is getting hit? It could be just because are stuff was built with old SDKs?
