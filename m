From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 16 Apr 2020 18:24:15 +0000
Message-ID: <82920.c614819763@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-614819763
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this amazing MR :) 
It worked great for me for 1-1 visioconfs, between a computer browser and another computer browser (firefox-chromium). 
When trying to add an android app client to the visioconf it bugs though. When cellphone joins the meeting, video and sound are shutoff for all users. Only text chat works. It might be a more-than-2-users issue rather than a cellphone app issue though.

Surprisingly your instance https://meet.b42.cz/ worked well in this scenario :  2 computer browsers and a cellphone app. 

Since I use an AWS EC2, it might be a security group issue (kind of AWS firewall). My allowed ports in security groups are 22, 80 and 443.
Scanning your ports show 
```
22/tcp   open  ssh
80/tcp   open  http
443/tcp  open  https
8080/tcp open  http-proxy
```
Do I need this "http-proxy" service and a 8080 open port ?

Other fact, video on your instance is substantially faster than on mine. Maybe issues are caused by my weaker cpu.
