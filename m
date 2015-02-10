From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 Activities window crashes
Date: Tue, 10 Feb 2015 16:30:20 +0000
Message-ID: <6191.c73731360@nixpkgs.nixlore.dev>
In-Reply-To: <6191@nixpkgs.nixlore.dev>
References: <6191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6191#issuecomment-73731360
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I think it's more related to the missing `XCURSOR_PATH` env variable. During the drag gnome-shell is probably trying to use a particular mouse icon, which is not found thus crashes. Now trying a quick patch.
