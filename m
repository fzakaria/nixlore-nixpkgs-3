From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSConnect GNOME Shell extension unable to find typelib
Date: Mon, 14 May 2018 09:23:02 +0000
Message-ID: <40474.c388752906@nixpkgs.nixlore.dev>
In-Reply-To: <40474@nixpkgs.nixlore.dev>
References: <40474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40474#issuecomment-388752906
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the extension doesn't work out of the box unfortunately, I made an attempt a while ago seeing if I could make it work.

The error you encountered is due to `gjs` itself not knowing where to find gtk. Adding `wrapGAppsHook` to gjs should fix that particular problem if I remember correctly.
