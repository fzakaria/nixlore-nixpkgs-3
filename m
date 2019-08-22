From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarts of accountservice crashes gnome3
Date: Thu, 22 Aug 2019 06:35:52 +0000
Message-ID: <47475.c523769756@nixpkgs.nixlore.dev>
In-Reply-To: <47475@nixpkgs.nixlore.dev>
References: <47475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47475#issuecomment-523769756
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to confirm that when using `autoLogin` in GDM that restarting the accounts-daemon does crash the session.  And ` systemd.services.accounts-daemon.restartIfChanged = false;` isn't a sufficient workaround.
