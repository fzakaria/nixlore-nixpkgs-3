From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document distributed builds and add test case
Date: Sun, 27 May 2018 09:11:16 +0000
Message-ID: <24914.c392316800@nixpkgs.nixlore.dev>
In-Reply-To: <24914@nixpkgs.nixlore.dev>
References: <24914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24914#issuecomment-392316800
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I failed to get it works on **nixos-18.03**. I have en error:

```
error: unable to start any build; either increase '--max-jobs' or enable remote builds
```

My configuration:

```nix
  ...
  nix = {
    autoOptimiseStore = true;
    maxJobs = 0; # disable build on local machine
    buildCores = 4;
    buildMachines = [
      {
        hostName = "builder";
        system = "x86_64-linux";
        maxJobs = 4;
        supportedFeatures = [ ];
        mandatoryFeatures = [ ];
      }
    ];
    distributedBuilds = true;
    extraOptions = ''
      builders-use-substitutes = true
    '';
  };
```

Of course, the root have access to builder and can run nix commands:

```bash
[root@nixie-laptop:~]# ssh builder nix-store --version
Warning: Permanently added 'debi,192.168.13.139' (ECDSA) to the list of known hosts.
nix-store (Nix) 2.0.2

[root@nixie-laptop:~]# nix ping-store --store ssh://builder
Warning: Permanently added 'debi,192.168.13.139' (ECDSA) to the list of known hosts.
```
