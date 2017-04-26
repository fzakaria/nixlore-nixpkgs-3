From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to pass crossSystem as an argument to nix-build
Date: Wed, 26 Apr 2017 02:27:58 +0000
Message-ID: <25215.c297219539@nixpkgs.nixlore.dev>
In-Reply-To: <25215@nixpkgs.nixlore.dev>
References: <25215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25215#issuecomment-297219539
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting... 281e690be6832f46f28dd8f22c7f2e6119ea44b4 is a temporary fix for that but I wonder if  there is an open issue for this in Nix? At the very least it needs to be mentioned in documentation. I peaked around in Nix internals before giving up. But the bad logic is probably right here: https://github.com/NixOS/nix/blob/master/src/libexpr/eval.cc#L1110
