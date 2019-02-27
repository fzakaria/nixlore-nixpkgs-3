From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libguestfs fails install test on unstable
Date: Wed, 27 Feb 2019 15:50:21 +0000
Message-ID: <55656.c467915685@nixpkgs.nixlore.dev>
In-Reply-To: <55656@nixpkgs.nixlore.dev>
References: <55656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55656#issuecomment-467915685
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be syntax, this is working for me:

```nix    
    packages =
    let 
      no-virt-vagrant = pkgs.vagrant.override (oldAttrs: rec {
        withLibvirt = false;
      });
    in
    with pkgs; [
      no-virt-vagrant
      ...
    ];
```
I'm installing it as a user package, but that shouldn't matter.
I think the issue is that override expects a function passed to it which returns a record as opposed to a record. Hope that helps you out.
