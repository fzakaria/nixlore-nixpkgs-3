From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk: search immodules.cache in $NIX_PROFILE
Date: Sun, 17 Apr 2016 22:37:59 +0000
Message-ID: <14568.c211124960@nixpkgs.nixlore.dev>
In-Reply-To: <14568@nixpkgs.nixlore.dev>
References: <14568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14568#issuecomment-211124960
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is a fair concern. Right now I cannot think of a good way to address it.
> We can add a note in the manual explaining that when running gtk app as root the user should use gksu or gksudo -k.

In general, one should not expect any GUI program, GTK or otherwise, NixOS or otherwise, to work with sudo. All of the toolkits and X itself rely far too heavily on environment settings. This is compounded by the fact that everything mysteriously depends on D-Bus nowadays :smiley:
