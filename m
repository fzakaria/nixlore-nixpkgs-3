From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: Fixed tab completion with sudo
Date: Tue, 20 May 2014 15:18:30 +0000
Message-ID: <2705.c43640020@nixpkgs.nixlore.dev>
In-Reply-To: <2705@nixpkgs.nixlore.dev>
References: <2705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2705#issuecomment-43640020
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is the file I'm patching:

```
function __fish_complete_subcommand_root -d "Run the __fish_complete_subcommand function using a PATH containing /sbin and /usr/sbin"
    set -lx PATH /sbin /usr/sbin $PATH
    __fish_complete_subcommand $argv
end
```

It introduces /sbin and /usr/sbin while it should not. If you think introducing ~/.nix-profile is probematic, I think I can just remove that line, because all sbin folders are already in my path anyway.
