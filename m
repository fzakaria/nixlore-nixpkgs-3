From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 11 Oct 2019 19:00:38 +0000
Message-ID: <70357.c541185440@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541185440
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that sucks. There's a small possibility that it requires 3.34.1 though looking at gdm and gnome-session commits there's nothing obvious that we didn't already pull into 3.34.0.

So this seems to just fix a subset of the rebuild switch issues, in particular rebuilds that don't touch the graphical session stuff in some way (in the extreme case "empty" rebuilds). But there's still rebuilds which can crash the session by touching the wrong bits (that was most likely the case in 3.32 too).
