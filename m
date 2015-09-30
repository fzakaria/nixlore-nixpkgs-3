From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: allow override of AuthorizedKeysFiles
Date: Wed, 30 Sep 2015 17:34:00 +0000
Message-ID: <10155.c144484935@nixpkgs.nixlore.dev>
In-Reply-To: <10155@nixpkgs.nixlore.dev>
References: <10155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10155#issuecomment-144484935
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing this is dangerous because it can cause people to be locked out of their systems. For instance, the VirtualBox NixOps image has:

```
services.openssh.authorizedKeysFiles = [ ".vbox-nixops-client-key" ];
```

With this PR, such VMs would no longer allow logging in via the keys in ~/.ssh/authorized_keys.
