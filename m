From: "jazmit" <jazmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql.initialScript appears to be broken
Date: Thu, 16 Jul 2020 11:36:04 +0000
Message-ID: <5227.c659354013@nixpkgs.nixlore.dev>
In-Reply-To: <5227@nixpkgs.nixlore.dev>
References: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227#issuecomment-659354013
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though this issue is from 2014, `initialScript` still appears to be broken, though perhaps for different reasons.   I'm not confident enough to go right ahead with a PR on this one but happy to if a maintainer could give me some pointers.

The issue seems to be that the contents of the initialScript are obtained using cat with the filepath converted to a string, but this will only work on the host system, not the target one.

Here is the relevant bit from https://github.com/NixOS/nixpkgs/blob/release-20.03/nixos/modules/services/databases/mysql.nix.
````
    # Execute initial script
    # using toString to avoid copying the file to nix store if given as path instead of string,
    # as it might contain credentials
    cat ${toString cfg.initialScript} | ${mysql}/bin/mysql -u root -N
````

When I deploy mysql as a container, the Systemd ExecStartPost script includes

````
cat /home/james/projects/schoolshape/ops/db/setup-mysql-users.sql | /nix/store/gq91i58bxxxqrr550k5z17sxg6ffxz9x-mysql-5.7.27/bin/mysql -u root -N
````

`/home/james` is a directory on the host system, and doesn't exist in the container! There's definitely something wrong here.

Also, the initialScript option only allows a file, not a string despite what the comment says.  Would simply removing 'toString' work?
