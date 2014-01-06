From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't set $TZ
Date: Mon, 06 Jan 2014 17:07:01 +0000
Message-ID: <1463.c31665628@nixpkgs.nixlore.dev>
In-Reply-To: <1463@nixpkgs.nixlore.dev>
References: <1463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1463#issuecomment-31665628
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this is because openjdk expects /etc/localtime to be a symlink to the timezone file, but on NixOS it's a symlink to a symlink.
