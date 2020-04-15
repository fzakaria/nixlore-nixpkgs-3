From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin: 10.5.3 -> 10.5.4, add link to nixos test
Date: Wed, 15 Apr 2020 11:06:58 +0000
Message-ID: <85140.c613973028@nixpkgs.nixlore.dev>
In-Reply-To: <85140@nixpkgs.nixlore.dev>
References: <85140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85140#issuecomment-613973028
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I just upgraded my server to use jellyfin 10.5.4, and it failed to start the service because of the "CinemaMode" plugin that I carried all the way from the migration from Emby. A simple solution is to move / remove the file `/var/lib/jellyfin/Emby.Server.CinemaMode.dll`. I don't know if we should do something packaging-wise, since these kinds of plugins come from Emby, and are [not supported](https://github.com/jellyfin/jellyfin/issues/480).
> 
> I could make a PR on the [migration guide](https://jellyfin.org/docs/general/administration/migrate-from-emby.html) to hint people that they should remove these plugins.

I once upon a time had to workaround a permissions issue in emby https://github.com/NixOS/nixpkgs/commit/a16c6d85a1291beede624cdc14833247610eb706. so handling things in that way can sometimes be easy.
Given that migration from emby isn't officially supported, mentioning this in that page would be a good idea.
