From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] trunk-combined fails to evaluate
Date: Thu, 10 Jan 2019 17:52:54 +0000
Message-ID: <53751.c453190714@nixpkgs.nixlore.dev>
In-Reply-To: <53751@nixpkgs.nixlore.dev>
References: <53751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53751#issuecomment-453190714
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be related to this evaluation error? It kind of looks like an incorrect path:

```
hydra-eval-jobs returned exit code 1:
trace: warning: config.services.gitea.database.password will be stored as plaintext
        in the Nix store. Use database.passwordFile instead.
trace: warning: config.services.gitea.database.password will be stored as plaintext
        in the Nix store. Use database.passwordFile instead.
trace: warning: config.services.gitea.database.password will be stored as plaintext
        in the Nix store. Use database.passwordFile instead.
trace: Default desktop manager (gnome-xorg) not found at evaluation time.
These are the known valid session names:
  services.xserver.desktopManager.default = "xterm";
  services.xserver.desktopManager.default = "none";
It's also possible the default can be found in one of these packages:
  gnome-session-3.30.1

restarting hydra-eval-jobs after job 'nixos.tests.installer.simpleUefiGrub.x86_64-linux' because heap size is at 11436838912 bytes
error: getting status of '/nix/store/1yyigv7yz0jlmxkhgnm3141g115fh30j-source/nixos/tests/tests': No such file or directory
```

Found at: https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors

It may be the memory thing as indicated by the second last line but the path missing sort of seems to be why it's exiting. Maybe that's a result of running out of memory.

Hope this is helpful info, still a bit new to this system. I've just been trying to figure out why I can't `rebuild switch` it seems like there was an earlier build which succeeded with issues #53067 as part of it. And while there looks to be some patches for that they're not making their way to the channels.
