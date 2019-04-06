From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Sat, 06 Apr 2019 18:43:54 +0000
Message-ID: <58994.c480527933@nixpkgs.nixlore.dev>
In-Reply-To: <58994@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#issuecomment-480527933
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might make sense to change the `sublime3`’s `common.nix` to make it reusable. After all they both use the same base.

Possibly, I don't have enough experience to comment on how nixos commonly does that, but it seems to be that there's enough differences between the sublime3 derivation and the sublime-merge derivation to not really make it worth it. They definitely share a few important bits of logic like the `pkexec` fixes, but sublime-merge is missing a lot of things that sublime3 does like supporting 32 bit systems, wrapping the `plugin_host`, creating a custom `sublime_bash` and fixing the Packages to use it, etc. Seems to me like you would need enough conditionals and overrides to account for the differences that it would just make the packages more difficult to maintain properly overall, but I don't know.
