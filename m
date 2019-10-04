From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 04 Oct 2019 21:16:02 +0000
Message-ID: <70357.c538562582@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-538562582
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried testing plymouth in a VM, but it's pretty buggy in nixos so it never shows with or without the extra stuff in gdm. Shouldn't hurt to include though.

I also added `mkdir -p /run/gdm/.config` in `pre-start` as gdm would fail if the directory wasn't there (happned with a few VMs).
