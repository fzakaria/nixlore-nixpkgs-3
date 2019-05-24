From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: validate ssh configs during build
Date: Fri, 24 May 2019 14:19:54 +0000
Message-ID: <58718.c495650319@nixpkgs.nixlore.dev>
In-Reply-To: <58718@nixpkgs.nixlore.dev>
References: <58718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58718#issuecomment-495650319
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So unless I'm missing something, the main issues with config validation at build time are (1) issues with cross-builds and (2) false-positives when having a complex config that only works in a certain environment.

(1) should be solvable by using `nativeBuildInputs` in the derivation that validates the config (I'll change that later that day)
(2) doesn't seem to be a problem according to my test results. To quote `sshd(8)`:

```
       -T     Extended test mode.  Check the validity of the configuration file, output  the  effective
              configuration  to stdout and then exit.  Optionally, Match rules may be applied by speci‐
              fying the connection parameters using one or more -C options.

       -t     Test mode.  Only check the validity of the configuration file and  sanity  of  the  keys.
              This is useful for updating sshd reliably as configuration options may change
```

If I understand thsi correctly, my approach simply checks the syntax and the used configuration keys.

Does this look ok to you? Or am I missing something?
