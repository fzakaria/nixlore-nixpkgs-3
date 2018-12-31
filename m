From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Tracker: no miners
Date: Mon, 31 Dec 2018 10:54:03 +0000
Message-ID: <53110.c450632471@nixpkgs.nixlore.dev>
In-Reply-To: <53110@nixpkgs.nixlore.dev>
References: <53110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53110#issuecomment-450632471
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, the miners are picked up from `XDG_DATA_DIRS`, and we cannot add them to tracker because that would cause a dependency cycle. Maybe we could add the miners to pathsToLink in the tracker module.
