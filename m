From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libguestfs fails install test on unstable
Date: Wed, 27 Feb 2019 12:05:29 +0000
Message-ID: <55656.c467837410@nixpkgs.nixlore.dev>
In-Reply-To: <55656@nixpkgs.nixlore.dev>
References: <55656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55656#issuecomment-467837410
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why this doesn't work for me:
```nix
    environment.systemPackages = with pkgs; [
      # other things
      (vagrant.override {
        withLibvirt = false;
      })
      # more other things
    ];
```

It fails on libguestfs... :disappointed:
