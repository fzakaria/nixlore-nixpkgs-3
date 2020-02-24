From: "dayflip" <dayflip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Mon, 24 Feb 2020 02:16:35 +0000
Message-ID: <80871.c590147053@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-590147053
X-GitHub-Login: dayflip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tokudan i had to convert it to png. to post it here.
From what I can tell. Half sec for display-manager.service and then 8 sec to user-175.slice to load. Then nscd.service took 21 sec. After that. 38.5 sec user-1000.slice. And dev-fuse.device took 19.5 sec.
![boots](https://user-images.githubusercontent.com/16393032/75125091-8f604b80-5670-11ea-93bb-b69341ae2cb2.png)

Don't think this is giving me the full picture. What other stuff can help pin point the long startup?

Just switch to kernel 4.19. Same issue. Should I upload both my configuration.nix and hardware-configuration.nix?
