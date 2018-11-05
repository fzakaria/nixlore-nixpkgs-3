From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Mon, 05 Nov 2018 16:36:31 +0000
Message-ID: <45463.c435942365@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-435942365
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have
```
[ilya@seaseq theano]$ declare -p | fgrep /run/user
declare -x XDG_RUNTIME_DIR="/run/user/1063"
```
in the normal shell and the following in `nix-shell` pulling `TheanoWithoutCuda`:
```
[ilya@seaseq theano]$ echo $NIXCH
/home/ilya/.nix-defexpr/channels/nixos-
[ilya@seaseq theano]$ nix-shell -I nixpkgs="${NIXCH}17.09" -p 'pkgs.python3.withPackages(ps: [ps.TheanoWithoutCuda])' --command 'declare -p | fgrep /run/user'
declare -x NIX_BUILD_TOP="/run/user/1063"
declare -x TEMP="/run/user/1063"
declare -x TEMPDIR="/run/user/1063"
declare -x TMPDIR="/run/user/1063"
declare -x XDG_RUNTIME_DIR="/run/user/1063"
```
These are exactly the same for 18.09 (I cannot test 18.03 as it cannot pull some cudaDNN files and asks to register with NVidia).

Given the test script
```
[ilya@seaseq theano]$ cat theano_test.py 
import theano as t
import theano.tensor as tt

state = t.shared(0)
inc = tt.iscalar('inc')
acc = t.function([inc], state, updates=[(state, state+inc)])

assert state.get_value() == 0
acc(1)
assert state.get_value() == 1
```
Theano 17.09 works if I do not change the `$HOME`
```
[ilya@seaseq theano]$ nix-shell -I nixpkgs="${NIXCH}17.09" -p 'pkgs.python3.withPackages(ps: [ps.TheanoWithoutCuda])' --command 'python theano_test.py'

[ilya@seaseq theano]$ nix-shell -I nixpkgs="${NIXCH}18.09" -p 'pkgs.python3.withPackages(ps: [ps.TheanoWithoutCuda])'
[nix-shell:~/tmp/theano]$ export HOME=/raid/data1/home/ilya/
[nix-shell:/home/ilya/tmp/theano]$ python theano_test.py 
...
Exception: Compilation failed (return status=1): impure path `/raid/data1/home/ilya/.theano/compiledir_Linux-3.10-el7.x86_64-x86_64-with-centos-7.5.1804-Core--3.6.6-64/lazylinker_ext/lazylinker_ext.so' used in link. collect2: error: ld returned 1 exit status.
```

while 18.09 fails in any case
```
[ilya@seaseq theano]$ nix-shell -I nixpkgs="${NIXCH}18.09" -p 'pkgs.python3.withPackages(ps: [ps.TheanoWithoutCuda])' --command 'python theano_test.py'
...
Exception: Compilation failed (return status=1): impure path `/raid/data1/home/ilya/.theano/compiledir_Linux-3.10-el7.x86_64-x86_64-with-centos-7.5.1804-Core--3.6.6-64/lazylinker_ext/lazylinker_ext.so' used in link. collect2: error: ld returned 1 exit status.

[ilya@seaseq theano]$ nix-shell -I nixpkgs="${NIXCH}18.09" -p 'pkgs.python3.withPackages(ps: [ps.TheanoWithoutCuda])'
[nix-shell:~/tmp/theano]$ export HOME=/raid/data1/home/ilya/
[nix-shell:/home/ilya/tmp/theano]$ python theano_test.py 
...
Exception: Compilation failed (return status=1): impure path `/raid/data1/home/ilya/.theano/compiledir_Linux-3.10-el7.x86_64-x86_64-with-centos-7.5.1804-Core--3.6.6-64/lazylinker_ext/lazylinker_ext.so' used in link. collect2: error: ld returned 1 exit status.
```

The location of the problematic file in my previous post is indeed weird. I can only get `ld` to complain about linking to something in `/run/user` if try to use theano from my running `nix-shell` environment and set `$HOME` to `/raid/data1/home/ilya`.
