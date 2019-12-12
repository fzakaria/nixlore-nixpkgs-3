From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc launch fails: Too many open files (regression from 19.09)
Date: Thu, 12 Dec 2019 18:44:51 +0000
Message-ID: <75467.c565133205@nixpkgs.nixlore.dev>
In-Reply-To: <75467@nixpkgs.nixlore.dev>
References: <75467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75467#issuecomment-565133205
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue and fixed it by adding `LimitNOFILE = 65536;` to the systemd unit for LXD. E.g. something like this (maybe someone has time to make a PR, I'm not using the official module, but it shouldn't make a difference):
```nix
      serviceConfig = {
        ExecStart = "@${pkgs.lxd.bin}/bin/lxd lxd --group lxd";
        Type = "simple";
        KillMode = "process"; # when stopping, leave the containers alone
        LimitNOFILE = 65536;
      };
```

The upstream recommendation is even higher (1048576): https://github.com/lxc/lxd/blob/master/doc/production-setup.md
