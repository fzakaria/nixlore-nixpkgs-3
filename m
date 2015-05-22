From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add config.services.openssh.moduliFile option so that users can replace the default file from OpenSSH
Date: Fri, 22 May 2015 14:15:45 +0000
Message-ID: <7941.c104671440@nixpkgs.nixlore.dev>
In-Reply-To: <7941@nixpkgs.nixlore.dev>
References: <7941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7941#issuecomment-104671440
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Instead of allowing `null`, I would do

```
services.sshd.moduliFile = mkDefault "${cfgc.package}/etc/ssh/moduli";
```
