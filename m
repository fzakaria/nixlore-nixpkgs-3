From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsync: Add rrsync as individual app
Date: Sat, 13 Feb 2016 17:33:28 +0000
Message-ID: <12973.c183709048@nixpkgs.nixlore.dev>
In-Reply-To: <12973@nixpkgs.nixlore.dev>
References: <12973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12973#issuecomment-183709048
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not install rrsync at the same time as rsync?

I figured not everyone wants rrsync (or any of the other tools in support/). Else they would be there already. And with this extra package one gets an environment for rrsync that just has rsync and perl and nothing else. Wonderful when you want to have your client machines drop data onto a server without risking anything else.

For example this will allow a certain ssh key to place files into a folder as root (to preserve permissions) and nothing else:

``` nix
users.users.root.openssh.authorizedKeys.keys = [
    ''## rsync from www
command="${pkgs.rrsync}/bin/rrsync /media/backupdrop/www-root",no-agent-forwarding,no-port-forwarding,no-pty,no-user-rc,no-X11-forwarding ssh-rsa AAAAB…ykw== root@www.example.com''
  ];
```

I am thinking about refactoring more stuff into the src expression: version number, patch and meta-information could all come from the base expression. Any opinions on that?
