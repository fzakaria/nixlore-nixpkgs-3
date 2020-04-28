From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.fingers: init at 1.0.1
Date: Tue, 28 Apr 2020 22:33:23 +0000
Message-ID: <85529.c620889868@nixpkgs.nixlore.dev>
In-Reply-To: <85529@nixpkgs.nixlore.dev>
References: <85529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85529#issuecomment-620889868
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These commits need squashed down before merging. And to make OfBorg happy, you should change title to something like ``tmuxplugin.tmux-fingers`` (sorry, I don't know the exact prefix, it's however you would build it via ``nix-build -A ...``).
This currently fails to evaluate because you haven't defined the variable ``version`` in the proper scope. You need to make the derivation a recursive set, like in 
https://github.com/NixOS/nixpkgs/blob/7e9f153d6f06ac02f01fe12438d3544214f7895b/pkgs/misc/tmux-plugins/default.nix#L101
