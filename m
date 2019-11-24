From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd's DHCPServer does not start a DHCP server.
Date: Sun, 24 Nov 2019 23:22:12 +0000
Message-ID: <73504.c557939795@nixpkgs.nixlore.dev>
In-Reply-To: <73504@nixpkgs.nixlore.dev>
References: <73504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73504#issuecomment-557939795
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir it's [v243.4](https://github.com/systemd/systemd-stable/releases/tag/v243.4) which contains the fix https://github.com/systemd/systemd-stable/commit/f5a4caa5418b87ebfb2c254a6a05e2c7c2ddbef1 .
```shell
$ git remote -v
origin	https://github.com/systemd/systemd-stable (fetch)
origin	https://github.com/systemd/systemd-stable (push)
$ git log -n1 f5a4caa5418b87ebfb2c254a6a05e2c7c2ddbef1
commit f5a4caa5418b87ebfb2c254a6a05e2c7c2ddbef1
Author: Lennart Poettering <lennart@poettering.net>
Date:   Wed Nov 13 10:32:26 2019 +0100

    time-util: treat /etc/localtime missing as UTC
    
    (cherry picked from commit bc9ecd484f1ebfe0de8b567c90f6cd867fbd5894)
$ git tag --contains f5a4caa5418b87ebfb2c254a6a05e2c7c2ddbef1
v243.4
```
