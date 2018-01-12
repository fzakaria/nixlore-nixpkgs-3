From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Fri, 12 Jan 2018 14:46:07 +0000
Message-ID: <33675.c357256723@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-357256723
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks for the link to the old PR. I will have a look at it. 

Re. "--skip-pip":
This way HA won't install anything on demand afaik. Every time a user would add a new component to her HA configuration, she would need to read the sourcecode of the activated component to get the list of needed python requirements and write them to the module configuration of her nixos home-assistant package. Not sure if this is very user friendly

@flokli told me about a feature were you can give the application some sort of "virtual environment" so home-assistant would be able to install it's dependencies with pip. Maybe this is better than listing all the requirements per hand?

(I start to think that HA was not the best choice for a first package when you want to learn packaging under NixOS *cough*)
