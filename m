From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Mon, 10 Apr 2017 12:21:20 +0000
Message-ID: <24786.c292933332@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-292933332
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually have a similar use case in one of my configuration files:

```nix
  users.extraUsers.git = {
    uid = config.ids.uids.git;
    group = "git";
    description = "Git User";
    home = "/home/git";
    createHome = true;
    shell = pkgs.git + "/bin/git-shell";
    openssh.authorizedKeys.keyFiles = [ ...
      ./nicolas.computer.pub
    ];
  };
```
