From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autoupgrade fails on laptops with wi-fi
Date: Thu, 13 Mar 2025 09:06:12 +0000
Message-ID: <73945.c2720504561@nixpkgs.nixlore.dev>
In-Reply-To: <73945@nixpkgs.nixlore.dev>
References: <73945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73945#issuecomment-2720504561
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed NixOS on my laptop and ran into this. Even worse, because of #274146 the service isn't even registered as failed. I don't know if `download-attempts` would fix it here, because if the Wifi is just not there (roaming) then it'll fail regardless. It should really retry once there is a network connection.

I suppose I could set the upgrade frequency higher, maybe every hour or so. Not ideal, but that would at least increase the likelyhood that it runs at a time when the laptop has internet.
