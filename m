From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Group management is broken
Date: Fri, 21 Sep 2018 12:28:10 +0000
Message-ID: <46966.c423514406@nixpkgs.nixlore.dev>
In-Reply-To: <46966@nixpkgs.nixlore.dev>
References: <46966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46966#issuecomment-423514406
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is no specific statement as to whether `nixos-rebuild switch` is atomic in any documentation, and of course there have been some issues about sources of non-atomicity like https://github.com/NixOS/nixpkgs/issues/12393 

The manual does say that some changes to the configuration require a reboot, although it only says it in the context of video drivers (where it is obviously unavoidable at least as long as we provide an option to use proprietary Nvidia drivers).

Fully declarative system configuration could coexist with a requirement of reboot for a reliable application of the new state; of course in practice `nixos-rebuild switch` is more convenient most of the time, but it is known to have limitations.

Provable atomicity with a proof worth anything is not likely, as it would require an init system with a formal semantics that includes support for atomicity.

(It's another story that there is no clear vision about acceptable complexity and performance costs of smaller race windows…)
