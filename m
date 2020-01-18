From: "Alan01252" <Alan01252@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3: Fix python package not being pinned
Date: Sat, 18 Jan 2020 10:01:40 +0000
Message-ID: <77701.c575884542@nixpkgs.nixlore.dev>
In-Reply-To: <77701@nixpkgs.nixlore.dev>
References: <77701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77701#issuecomment-575884542
X-GitHub-Login: Alan01252
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No this is great thank you. The problem I was having is I wanted "stable" python but "unstable" aiohttp and that combination I just could not figure out. I should probably just move to unstable python.
I should also mention to get ubridge to work proplerly with gns3 ( using local server ) I had to make sure that all the executables were started in the same directory so I've got this.

`
security.wrappers.gns3 = {
    source  = "${pkgs.myGns3.guiStable.out}/bin/gns3";
    owner   = "nobody";
    group   = "nogroup";
   };

   security.wrappers.gns3server = {
    source  = "${pkgs.myGns3.serverStable.out}/bin/gns3server";
    owner   = "nobody";
    group   = "nogroup";
   };


   security.wrappers.ubridge = {
    source  = "${pkgs.ubridge.out}/bin/ubridge";
    owner   = "nobody";
    group   = "nogroup";
    capabilities = "cap_net_admin,cap_net_raw+ep";
   };

In my configuration to make this work
