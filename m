From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-settings-daemon: fix #14168
Date: Mon, 22 Apr 2019 18:09:13 +0000
Message-ID: <57620.c485498095@nixpkgs.nixlore.dev>
In-Reply-To: <57620@nixpkgs.nixlore.dev>
References: <57620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57620#issuecomment-485498095
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, seems like `getuid()` simply returns the actual user id (as oppsosed to `geteuid()` which returns the _effective_ id) so we'd have to patch gsd for it to be used with setuid.

Seeing that the problem is a new polkit policy file, but an old gsd application (https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-381759563) your fix should hopefully work. Seems sane to me :+1:
