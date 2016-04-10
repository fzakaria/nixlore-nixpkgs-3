From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oxygen theme doesn't appear in lxappearance
Date: Sun, 10 Apr 2016 12:07:22 +0000
Message-ID: <14497.c207971925@nixpkgs.nixlore.dev>
In-Reply-To: <14497@nixpkgs.nixlore.dev>
References: <14497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14497#issuecomment-207971925
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to solve it myself, it was stupidly easy, just had to think of it.

The key is in the location of themes. With the cp command (posted it in "steps to reproduce") what it does is it creates the following folder structure in your home folder: ".themes/themes/name_of_theme" and lxappearance needs it to be just ".themes/name_of_theme"
Just cut the themes you want from .themes/themes folder and paste it in .themes.

I know it looks pretty stupid, but sometimes it's the easiest stuff that we overlook. Hope that this will help someone if anyone should have this problem in the future.
