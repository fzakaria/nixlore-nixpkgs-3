From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partition-manager: 3.0.1 -> 3.3.1
Date: Tue, 22 May 2018 07:19:42 +0000
Message-ID: <40895.c390888347@nixpkgs.nixlore.dev>
In-Reply-To: <40895@nixpkgs.nixlore.dev>
References: <40895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40895#issuecomment-390888347
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> makeWrapper belongs in nativeBuildInputs.

thanks, missed that :+1: 

> With this, the program is wrapped twice: once by wrapGAppsHook (why, it's a KDE app?) and once by makeWrapper. Looks quite ugly. Any chance you can make it work with only one wrapper?

I'm admittedly not sure, that's been introduced in be7b7d908f82e8ab16c43ffd0e240addd6f4018a.
I'll see what happens when removing `wrapGAppsHook`, but you're absolutely right, nested wrappers are quite ugly.
