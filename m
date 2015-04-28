From: "vu3rdd" <vu3rdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 10:51:39 +0000
Message-ID: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611
X-GitHub-Login: vu3rdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using nix-shell and the quick start example in the manual (step #6
listed here: https://nixos.org/nix/manual/) does not seem to work for
me:

```
[ram@nixos:~] nix-shell -p hello
these paths will be fetched (0.04 MiB ...

*** Downloading ....

[ram@nixos:~]$ hello
The program `hello' is currently not installed ...
...
[ram@nixos:~]$ exit

[ram@nixos:~]$

Note that the prompt string didn't change when we entered the nix-shell. 

If I do:

[ram@nixos:~]$ nix-shell -p hello --pure

[nix-shell:~]$ hello
Hello, world!

[nix-shell:~]$
```

Now, I figured that I have bashCompletion enabled in the /etc/nixos/configuration.nix. 
`programs.bash.enableCompletion = true;`
If I comment this line out and do `nixos-rebuild switch`, then `nix-shell` works as expected (both with and without the `-pure` flag).

I believe this is a bug. `nix-shell -v` does not seem to show anything interesting w.r.t this particular behaviour, so not including the output of that here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7611
