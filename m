From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo must be owned by uid 0 and have the setuid bit set
Date: Fri, 17 Feb 2017 21:08:24 +0000
Message-ID: <22914.c280766874@nixpkgs.nixlore.dev>
In-Reply-To: <22914@nixpkgs.nixlore.dev>
References: <22914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22914#issuecomment-280766874
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pstn's occurence was due to the setuid sudo binary being moved from `/run/setuid-wrappers` to `/run/wrappers/bin` and his PATH not yet being updated. I'll add a temporary symlink before the release.
