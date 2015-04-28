From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 11:09:07 +0000
Message-ID: <7611.c97021747@nixpkgs.nixlore.dev>
In-Reply-To: <7611@nixpkgs.nixlore.dev>
References: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611#issuecomment-97021747
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this error. On my system, everything works as expected:

```
[simons@latitude:~]$ nix-shell -p hello
these paths will be fetched (0.00 MiB download, 0.19 MiB unpacked):
  /nix/store/qbjjyf1s5lhc59vir6rj7j1zxzq4i6w4-hello-2.10
fetching path ‘/nix/store/qbjjyf1s5lhc59vir6rj7j1zxzq4i6w4-hello-2.10’...

*** Trying to download/patch ‘/nix/store/qbjjyf1s5lhc59vir6rj7j1zxzq4i6w4-hello-2.10’

*** Step 1/1: downloading ‘http://hydra.nixos.org/nar/qbjjyf1s5lhc59vir6rj7j1zxzq4i6w4-hello-2.10’ to ‘/nix/store/qbjjyf1s5lhc59vir6rj7j1zxzq4i6w4-hello-2.10’
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 46674    0 46674    0     0  58861      0 --:--:-- --:--:-- --:--:-- 65553

[nix-shell:~]$ type -p hello
/nix/store/qbjjyf1s5lhc59vir6rj7j1zxzq4i6w4-hello-2.10/bin/hello

[nix-shell:~]$ hello
Hello, world!
```

Personally, I believe it's far more likely that the cause for this issue is @vu3rdd's `~/.bashrc` setup than a bug in `nix-shell`. `nix-shell` doesn't care whether bash completion is enabled or not; it just sets up a bunch of environment variables and executes a shell. What this shell does, however, is to some extend dependent on what the user configured their shell to do at start-up.
