From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: don't search for units in current-system
Date: Thu, 02 Feb 2017 16:31:37 +0000
Message-ID: <22354.c277007723@nixpkgs.nixlore.dev>
In-Reply-To: <22354@nixpkgs.nixlore.dev>
References: <22354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22354#issuecomment-277007723
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus If I interpreted it properly it meant that without this flag an extra dependency (presumably between multiple outputs as it was added as part of that work) was created. I assumed that it was from `dbus.lib` to `dbus.out` but I don't see such a dependency with this patch -- and nothing else of interest. @vcunat -- if that interpretation seems wrong please correct me!

`datadir` in Makefile was removed because it's not needed now -- it was because otherwise all data files would be installed to `/run/current-system/sw/share`, not to `$out/share`.
