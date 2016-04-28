From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Thu, 28 Apr 2016 18:54:50 +0000
Message-ID: <14907.c215527470@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-215527470
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using `set` instead of `env` is very dangerous, because it not only shows exported variables but also shell-internal variables. In addition to that it handles different types with different syntax.

What I think is the problem on Darwin is that the contents of a function is recognized as a variable name here. For example if I run `set` within `bash` on my system I get the following along the lines:

```
command_not_found_handle () 
{ 
    local p=/run/current-system/sw/bin/command-not-found;
    if [ -x $p -a -f /nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite ]; then
        $p "$@";
        if [ $? = 126 ]; then
            "$@";
        else
            return 127;
        fi;
    else
        echo "$1: command not found" 1>&2;
        return 127;
    fi
}
```

While `command_not_found_handle` isn't usually set inside `stdenv`, other functions may have been set and whenever there is a line within that function without prior whitespace it might end up getting included in `substitute`.
