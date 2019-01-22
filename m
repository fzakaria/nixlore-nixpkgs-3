From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image: amazon-init script checks for nix expressions in userdata correctly
Date: Tue, 22 Jan 2019 13:34:52 +0000
Message-ID: <50763.c456400843@nixpkgs.nixlore.dev>
In-Reply-To: <50763@nixpkgs.nixlore.dev>
References: <50763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50763#issuecomment-456400843
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Added the else clause as advised.
@edolstra It is definitely not necessary but it can prevent copying wrong expressions to `/etc/nixos/configuration.nix`
Provding `this is whatever`  as user data results in this
```
[root@ip-10-100-46-187:~]# cat /etc/nixos/configuration.nix 
this is whatever
[root@ip-10-100-46-187:~]# 
```
