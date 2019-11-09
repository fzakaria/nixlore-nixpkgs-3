From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: remove redundant dependency on network.target
Date: Sat, 09 Nov 2019 09:56:04 +0000
Message-ID: <73061.c552084460@nixpkgs.nixlore.dev>
In-Reply-To: <73061@nixpkgs.nixlore.dev>
References: <73061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73061#issuecomment-552084460
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I however don't understand your last 3 comments, sorry

If add to my configuration 
```
  systemd.services.samba-smbd = {
    after = [ "samba-nmbd.service" ];
  };
```
when the startup OS, the samba service works.
How to add samba-smbd service dependency on samba-nmbd.service.
With https://github.com/NixOS/nixpkgs/pull/73061#issuecomment-551950566 - bad work
