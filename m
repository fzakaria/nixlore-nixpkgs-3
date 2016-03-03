From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a command_not_found_handler for zsh
Date: Thu, 03 Mar 2016 23:10:30 +0000
Message-ID: <13608.c192011896@nixpkgs.nixlore.dev>
In-Reply-To: <13608@nixpkgs.nixlore.dev>
References: <13608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13608#issuecomment-192011896
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a `command_not_found_handler` but my shell does not seem to run it(?)
Edit: Actually, it does run, but `/run/current-system/sw/bin/command-not-found sox` returns `command not found`

This is what happens for me:

```
~> echo $SHELL
/nix/store/jpwva2ny7n7pl8ffbzcqv5w97318r0w3-zsh-5.2/bin/zsh
~> sox
sox: command not found
~> which command_not_found_handler
command_not_found_handler () {
        local p=/run/current-system/sw/bin/command-not-found 
        if [ -x $p -a -f /nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite ]
        then
                $p "$@"
                if [ $? = 126 ]
                then
                        "$@"
                fi
        else
                return 127
        fi
}
~> 
```
