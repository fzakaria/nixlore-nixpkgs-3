From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloning from gogs over SSH complains about a missing store path
Date: Tue, 18 Sep 2018 21:05:28 +0000
Message-ID: <46867.c422554588@nixpkgs.nixlore.dev>
In-Reply-To: <46867@nixpkgs.nixlore.dev>
References: <46867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46867#issuecomment-422554588
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this:

```
[root@kodenine:/var/lib/gogs]# grep -R vksmq
grep: templates: No such file or directory
grep: warning: .nix-defexpr/channels_root/nixos/nixpkgs: recursive directory loop
.ssh/authorized_keys:command="/nix/store/vksmqbsn9ari5dmppk549gsyznsry92i-gogs-0.11.29-bin/bin/gogs serv key-2 --config='/var/lib/gogs/custom/conf/app.ini'",no-port-forwarding,no-X11-forwarding,no-agent-forwarding,no-pty hella redacted sean@scuba
grep: .nix-profile: No such file or directory
grep: public: No such file or directory
```

Looks like this needs to be updated correctly?
