From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: do not order `plymouth-quit` after `display-manager`
Date: Tue, 15 Oct 2019 17:38:17 +0000
Message-ID: <71115.c542324861@nixpkgs.nixlore.dev>
In-Reply-To: <71115@nixpkgs.nixlore.dev>
References: <71115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71115#issuecomment-542324861
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like this mostly fails in «nice» way on my hardware:
```
okt. 15 18:56:30 x1 systemd[1]: display-manager.service: Found ordering cycle on plymouth-quit.service/start
okt. 15 18:56:30 x1 systemd[1]: display-manager.service: Found dependency on display-manager.service/start
okt. 15 18:56:30 x1 systemd[1]: display-manager.service: Job plymouth-quit.service/start deleted to break ordering cycle starting with display-manager.service/start
```
