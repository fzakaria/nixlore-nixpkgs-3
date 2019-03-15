From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/icingaweb2: Replace most options with toINI
Date: Fri, 15 Mar 2019 22:51:43 +0000
Message-ID: <57716.c473465412@nixpkgs.nixlore.dev>
In-Reply-To: <57716@nixpkgs.nixlore.dev>
References: <57716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57716#issuecomment-473465412
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking pretty awesome! I've become a fan of this approach after @Infinisil explained the benefits to me as well, but I think database should still have nixos options so you can do passwordFile. I'd also argue for nixos options for the database because it's nice to abstract that away from the user. For this type of application database is not optional so it's nice to be able to provide the options for the user without requiring them to read any application specific documentation. Keeping users as close to `services.appname.enable = true;` and they have a working application should be the goal, not having to read application documentation unless they need something out of the ordinary.

What's your opinion about database options remaining nixos options?
