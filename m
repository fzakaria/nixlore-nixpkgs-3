From: "cpakkala" <cpakkala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraGroups not working
Date: Fri, 30 Mar 2018 23:34:27 +0000
Message-ID: <37590.c377646056@nixpkgs.nixlore.dev>
In-Reply-To: <37590@nixpkgs.nixlore.dev>
References: <37590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37590#issuecomment-377646056
X-GitHub-Login: cpakkala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to add my user to the adbusers group and it turns out the group doesn't actually get created unless you set programs.adb.enable = true.  Setting extraGroups doesn't actually create a group, nor does it complain that the group doesn't exist when running nixos-rebuild.
