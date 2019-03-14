From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon not working
Date: Thu, 14 Mar 2019 00:10:20 +0000
Message-ID: <57327.c472654403@nixpkgs.nixlore.dev>
In-Reply-To: <57327@nixpkgs.nixlore.dev>
References: <57327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57327#issuecomment-472654403
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok found out there was an `.xsession` script so it took precedence and failed in a particularly interesting appearance.

So it seems a lot of our users like a lightweight windowmanager, (i3 in this case) and DE.


Also noticed that  `org.freedesktop.Accounts.User.Session` was `== plasma5` from a last session?
Don't know about that, but not using an `.xsesison` script fixed this, so I think it's safe to close.
