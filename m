From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh : promptinit and compinit definition files not found
Date: Wed, 14 Jan 2015 05:25:55 +0000
Message-ID: <5571.c69870921@nixpkgs.nixlore.dev>
In-Reply-To: <5571@nixpkgs.nixlore.dev>
References: <5571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5571#issuecomment-69870921
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who might need it:

```
print -r /nix/store/*zsh-5.0.7/share/zsh/5.0.7/functions([-1]) 
```

Should give you a  path to put into a configuration.nix:

```
environment.interactiveShellInit =  ''
export FPATH=/nix/store/LONG HASH-zsh-5.0.7/share/zsh/5.0.7/functions:$FPATH
""
```

`nixos-rebuild switch` and you have a usable system until 766207c is reverted.
