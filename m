From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sun, 22 Mar 2020 14:19:06 +0000
Message-ID: <81626.c602207640@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-602207640
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the status of the capabilities patch again?

It's working (had to do some trivial changes on mutter upgrade). I thought we might be able to drop it, since gnome-shell now launches most stuff in the systemd user scope, but I see now that I have several processes which are launched from gnome-shell (eg. android-studio and spotify). So it's probably best to keep it for now.
