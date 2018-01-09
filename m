From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] librepcb-unstable: init at 2017-12-29
Date: Tue, 09 Jan 2018 00:04:01 +0000
Message-ID: <33630.r87376351@nixpkgs.nixlore.dev>
In-Reply-To: <33630@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630#pullrequestreview-87376351
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for PR!

I've left some comments. 

During build I am receiving a few lines like this:

```
g++ -c -pipe -Wextra -O2 -fPIC -std=gnu++11 -Wall -W -D_REENTRANT -DQUAZIP_STATIC -DAPP_VERSION=\"0.1.0\" -DFIp
/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash: git: command not found
g++ -c -pipe -Wextra -O2 -fPIC -std=gnu++11 -Wall -W -D_REENTRANT -DQUAZIP_STATIC -DAPP_VERSION=\"0.1.0\" -DFIp
```

Should we provide git to extract the current treeish/tag to be displayed during runtime?

When trying to execute the application I am getting the following error:
```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".
```
