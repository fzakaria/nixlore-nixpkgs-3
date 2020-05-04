From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: add zeek module and fix zeekctl to deploy it.
Date: Mon, 04 May 2020 07:55:15 +0000
Message-ID: <86494.c623314518@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494#issuecomment-623314518
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim 
- I have no idea how to fix this issue for Zeekctl. 

> if we did not solve the Zeekctl problem which running on NixOS(sandbox mode). I'm going to write a Systemd of Zeek for NixOS that can be running with some arguments of the interface instead of zeekctl to deploy it.

- One of another  solution  which **Without Zeekctl deploy**
- systemd workindDirecotry /var/lib/zeek/logs
```.
../scripts/run-zeek -1 -i eno1 -U .status -p zeekctl -p zeekctl-live -p standalone -p local -p zeek local.zeek zeekctl zeekctl/standalone zeekctl/auto
```
![image](https://user-images.githubusercontent.com/21156405/80946406-d9695a00-8da2-11ea-9d61-c751ab0c969f.png)
