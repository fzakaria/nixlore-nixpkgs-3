From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Duosec no longer installable on 15.09/16.04
Date: Sat, 09 Apr 2016 21:14:20 +0000
Message-ID: <10088.c207855026@nixpkgs.nixlore.dev>
In-Reply-To: <10088@nixpkgs.nixlore.dev>
References: <10088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10088#issuecomment-207855026
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also present in 16.03

``` bash
[root@dixsept:/home/kranium]# nixos-version
16.03.526.567b65d (Emu)

[root@dixsept:/home/kranium]# nixos-rebuild switch
building Nix...
building the system configuration...
error: attribute ‘sshd’ missing, at /nix/store/d96cqvy5mdpm3mrbb5677kl4kdckwijf-nixos-16.03.526.567b65d/nixos/nixpkgs/nixos/modules/security/duosec.nix:28:16
(use ‘--show-trace’ to show detailed location information)
```

heres my relevant configuration.nix to reproduce:

``` nix
  security.duosec = {
    host = "api-REDACTED.duosecurity.com";
    ikey = "------REDACTED------";
    skey = "----------------REDACTED----------------";
    prompts = 1;
    autopush = true;
    ssh.enable = true;
  };
```
