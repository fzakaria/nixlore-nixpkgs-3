From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin: 10.5.3 -> 10.5.4, add link to nixos test
Date: Wed, 15 Apr 2020 08:49:50 +0000
Message-ID: <85140.c613907562@nixpkgs.nixlore.dev>
In-Reply-To: <85140@nixpkgs.nixlore.dev>
References: <85140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85140#issuecomment-613907562
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just upgraded my server to use jellyfin 10.5.4, and it failed to start the service because of the "CinemaMode" plugin that I carried all the way from the migration from Emby. A simple solution is to move / remove the file `/var/lib/jellyfin/Emby.Server.CinemaMode.dll`. I don't know if we should do something packaging-wise, since these kinds of plugins come from Emby, and are [not supported](https://github.com/jellyfin/jellyfin/issues/480).

I could make a PR on the [migration guide](https://jellyfin.org/docs/general/administration/migrate-from-emby.html) to hint people that they should remove these plugins.
