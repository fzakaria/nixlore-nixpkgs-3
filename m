From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Wed, 30 Nov 2022 16:57:03 +0000
Message-ID: <20182.c1332465340@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-1332465340
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like the idea of fetching the information about which release is the newest as that requires an online service, a connection to be made to it and of course all of that needs to be implemented. Seems like overengineering to me.

I think we should simply put an eval warning into a NixOS channel when it goes EOL. On every rebuild using such an EOL channel, the user would then see the warning where they'd be directed to https://nixos.org where they could inform themself about what is newest release, what's new in it, what the breaking changes are etc. and then manually update.
