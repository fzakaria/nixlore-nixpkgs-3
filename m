From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev service: restart on rules change
Date: Wed, 03 Feb 2016 13:06:06 +0000
Message-ID: <12797.c179219379@nixpkgs.nixlore.dev>
In-Reply-To: <12797@nixpkgs.nixlore.dev>
References: <12797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12797#issuecomment-179219379
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I've seen this -- I don't have much Perl skills but if I understood correctly, we reload all daemons listed in `$reloadListFile`, which points to `/run/systemd/reload-list`. But I see no place where it is actually populated, and `grep -r reload-list` in `nixos` returns nothing except this script.

However, I just have tried to do `grep -r restart-list` and it came up with nothing too, so it _should_ be populated somewhere after all...

EDIT: I've noticed more things which we do to `reloadListFile` later, let me read it...
