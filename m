From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh option 'interactiveShellInit' not respecting set value
Date: Wed, 19 Apr 2017 08:04:08 +0000
Message-ID: <24963.c295151743@nixpkgs.nixlore.dev>
In-Reply-To: <24963@nixpkgs.nixlore.dev>
References: <24963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24963#issuecomment-295151743
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the zsh module again it looks like it expects you to set not `programs.zsh.interactiveShellInit` but `environment.interactiveShellInit`, that way the defaults provided by zsh.nix will come before (and be overridden by) your settings. Alternatively, you could set `programs.zsh.interactiveShellInit` to `lib.mkForce (your-settings)`, but in this case most of the functionality provided by the module will be removed.
