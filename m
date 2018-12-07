From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel tries to recompile when building system from nix-shell
Date: Fri, 07 Dec 2018 21:05:22 +0000
Message-ID: <51681.c445365150@nixpkgs.nixlore.dev>
In-Reply-To: <51681@nixpkgs.nixlore.dev>
References: <51681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51681#issuecomment-445365150
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! Thank you! Reverting that exact (merge) commit in my local repo gives the expected behaviour:

```shell
$ nix-shell -p [] --run "nix build -f nixos system"
trace: Optimising i3-gaps
trace: Optimising ag
trace: Optimising htop
trace: Optimising netcat-gnu
[1/13/23 built, 0.0 MiB DL]
error: interrupted by the user
$ # Building kernel
$ git revert -m 1 c67ccd34c08fdb4e97c647c3fb09c1eb6e5431c6
[detached HEAD 9a59ea57b52] Revert "Merge pull request #47909 from teto/menuconfig"
 1 file changed, 2 deletions(-)
$ nix-shell -p [] --run "nix build -f nixos system"
trace: Optimising i3-gaps
trace: Optimising ag
trace: Optimising htop
trace: Optimising netcat-gnu
[18 built, 0.0 MiB DL
$ # Not building kernel! 
```

That still leaves open the question what to do with this problem.
