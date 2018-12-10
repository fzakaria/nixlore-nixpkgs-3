From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Mon, 10 Dec 2018 23:01:57 +0000
Message-ID: <50957.c446007507@nixpkgs.nixlore.dev>
In-Reply-To: <50957@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#issuecomment-446007507
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This program has no python tests so can you add?
> 
> Does it make sense? If they're added later on, we need to remember to set `doCheck = false`; does leaving it as is create any inconvenience?

I'm not sure what you mean.
`doCheck` value controls if the check phase is executed.
By default tests are run in python (in nixpkgs) and because they're no tests we are running the checkPhase unnecessarily. So we should disable the execution of the checkPhase.
