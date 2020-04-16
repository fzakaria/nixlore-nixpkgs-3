From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Thu, 16 Apr 2020 17:55:14 +0000
Message-ID: <83770.c614803528@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-614803528
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai how would you suggest to make this working? Say I have 
```
services.postgresql.enable = true;
environment.systemPackages = [ pkgs.postgresql ];
```
Say we also change `postgresql.conf` socket dir, so server starts with `/run/postgresql`. What socket dir will `psql` use by default? `/tmp`?
