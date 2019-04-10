From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alertmanager: 0.15.3 -> 0.16.2
Date: Wed, 10 Apr 2019 13:59:14 +0000
Message-ID: <59264.c481702739@nixpkgs.nixlore.dev>
In-Reply-To: <59264@nixpkgs.nixlore.dev>
References: <59264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59264#issuecomment-481702739
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we're at it, we should remove the use of the `nobody` user and use `DynamicUser` instead. Also see 
https://github.com/NixOS/nixpkgs/issues/55370

Given that `alertmanager` doesn't store any state on disk, I think this is a safe change.


could simply be:
```
ExecStart=...
User=alertmanager
Group=alertmanager
DynamicUser=true
```
