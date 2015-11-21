From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee bash completion: have: command not found
Date: Sat, 21 Nov 2015 00:05:57 +0000
Message-ID: <10936.c158563492@nixpkgs.nixlore.dev>
In-Reply-To: <10936@nixpkgs.nixlore.dev>
References: <10936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10936#issuecomment-158563492
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this in `bash_completion`:

```
: ${BASH_COMPLETION_COMPAT_DIR:=/nix/store/0n5465csmqvgy8hssvp2nw14hfdsybf2-bash-completion-2.1/etc/bash_completion.d}
...
# source compat completion directory definitions                                 
if [[ -d $BASH_COMPLETION_COMPAT_DIR && -r $BASH_COMPLETION_COMPAT_DIR && \          
    -x $BASH_COMPLETION_COMPAT_DIR ]]; then                                      
    for i in $(LC_ALL=C command ls "$BASH_COMPLETION_COMPAT_DIR"); do            
        i=$BASH_COMPLETION_COMPAT_DIR/$i                                         
        [[ ${i##*/} != @($_backup_glob|Makefile*|$_blacklist_glob) \             
            && -f $i && -r $i ]] && . "$i"                                       
    done                                                                         
fi                                                                               
unset i _blacklist_glob                                                          

# source user completion file                                                    
[[ ${BASH_SOURCE[0]} != ~/.bash_completion && -r ~/.bash_completion ]] \         
    && . ~/.bash_completion                                                      
unset -f have                                                                    
unset have
```

Which explains why we're not seeing it. It gets unset before `bash_completion` exits. Only the completions sourced before that (user completions and /nix/store/0n5465csmqvgy8hssvp2nw14hfdsybf2-bash-completion-2.1/etc/bash_completion.d) get the benefit of using `have`. I'm not sure what the best fix for this is. For sure the easiest fix is to just patch `bumblebee` to use `_have`, but maybe other packages will have the same problem.
