From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing VirtualBox from unstable
Date: Tue, 27 Feb 2018 21:49:30 +0000
Message-ID: <35440.c369038509@nixpkgs.nixlore.dev>
In-Reply-To: <35440@nixpkgs.nixlore.dev>
References: <35440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35440#issuecomment-369038509
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would need to extend the `virtualbox` module to be able to specify something different than `pkgs.virtualbox` (similar to how this is done with `programs.java.package`)

Afterwards, you would need to instantiate `pkgs/os-specific/linux/virtualbox/default.nix`, passing kernel and the selected virtualbox package.
