From: "jamesray1" <jamesray1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry 'nixpkgs' does not exist, ignoring
Date: Fri, 21 Jun 2019 07:47:30 +0000
Message-ID: <63602.c504328314@nixpkgs.nixlore.dev>
In-Reply-To: <63602@nixpkgs.nixlore.dev>
References: <63602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63602#issuecomment-504328314
X-GitHub-Login: jamesray1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more testing via https://lethalman.blogspot.com/2014/09/nix-pill-15-nix-search-paths.html and https://nixos.org/nix/manual/#idm47361539530016:
```
 17:40:03  ✘  jr@fm  ~  ⬡ v8.16.0 
$ nix-instantiate --eval -E '<ping>'
error: file 'ping' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:1

 17:40:05  ✘  jr@fm  ~  ⬡ v8.16.0 
$ NIX_PATH=$PATH nix-instantiate --eval -E '<ping>'
/usr/bin/ping

 17:40:17  jr@fm  ~  ⬡ v8.16.0 
$ nix-instantiate -I /bin --eval -E '<ping>'
/bin/ping

 17:40:27  jr@fm  ~  ⬡ v8.16.0 
$ NIX_PATH="ping=/bin/ping" nix-instantiate --eval -E '<ping>' 
/bin/ping

 17:41:31  jr@fm  ~  ⬡ v8.16.0 
$ NIX_PATH="ping=/bin/foo" nix-instantiate --eval -E '<ping>'
warning: Nix search path entry '/bin/foo' does not exist, ignoring
error: file 'ping' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:1

 17:41:42  ✘  jr@fm  ~  ⬡ v8.16.0 
$ nix-instantiate --eval -E '<nixpkgs>'
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:1

 17:42:30  ✘  jr@fm  ~  ⬡ v8.16.0 
$ echo $NIX_PATH


 17:43:29  jr@fm  ~  ⬡ v8.16.0 
$ nix-env -qa 

 17:44:40  jr@fm  ~  ⬡ v8.16.0  7s 
$ ix-env -i hello
zsh: command not found: ix-env

 17:44:48  ✘  jr@fm  ~  ⬡ v8.16.0 
$ nix-env -i hello
error: selector 'hello' matches no derivations

 17:44:53  ✘  jr@fm  ~  ⬡ v8.16.0 
$ nix-env --help

 17:45:44  jr@fm  ~  ⬡ v8.16.0 
$ nix-channel --update nixpkgs
unpacking channels...
error: cloning builder process: Operation not permitted
error: unable to start build process
error: program '/usr/local/bin/nix-env' failed with exit code 1

 17:46:09  ✘  jr@fm  ~  ⬡ v8.16.0  7s 
$ sudo nix-channel --update nixpkgs
[sudo] password for jr: 
warning: the group 'nixbld' specified in 'build-users-group' does not exist
unpacking channels...
warning: the group 'nixbld' specified in 'build-users-group' does not exist
error: the group 'nixbld' specified in 'build-users-group' does not exist
error: program '/usr/local/bin/nix-env' failed with exit code 1

 17:46:30  ✘  jr@fm  ~  ⬡ v8.16.0 
$ 
```
