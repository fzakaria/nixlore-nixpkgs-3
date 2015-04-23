From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: Errors in hooks (such as postUnpack) get ignored
Date: Thu, 23 Apr 2015 15:12:47 +0000
Message-ID: <7524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7524
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that errors in stdenv hooks are being ignored.

For example, if I add this to `pkgs/tools/networking/socat/default.nix`:
```
  postUnpack = '' 
    false
    true
  '';
```
Then when I run `nix-build '<nixpkgs>' -A pkgs.socat`, it will succeed even though it should fail, because a subcommand failed (the `false` subcommand).

I'm not completely sure about the following, but as far as I can see, the problem is that `pkgs/stdenv/generic/setup.sh` has this code:
``` bash
 15 runHook() {                                                                                          
 16     local hookName="$1"                                                                              
 17     shift                                                                                            
 18     local var="$hookName"                                                                            
 19     if [[ "$hookName" =~ Hook$ ]]; then var+=s; else var+=Hooks; fi                                  
 20     eval "local -a dummy=(\"\${$var[@]}\")"                                                          
 21     for hook in "_callImplicitHook 0 $hookName" "${dummy[@]}"; do                                    
 22         if ! _eval "$hook" "$@"; then return 1; fi                                                   
 23     done                                                                                             
 24     return 0                                                                                         
 25 }                                                                                                    
```
In line 22, we are evaluating the hook in the context of an `if` condition.

According to [this comment](http://unix.stackexchange.com/a/65564), POSIX specifies that `set -e` gets ignored if we're running inside an `if` condition. And it seems that there is nothing that we can do to get `set -e` to be obeyed when running inside that context, not even starting a subshell...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7524
