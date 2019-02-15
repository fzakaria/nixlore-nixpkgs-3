From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to auto-mount drive as user, not root?
Date: Fri, 15 Feb 2019 08:59:53 +0000
Message-ID: <55807.c463959647@nixpkgs.nixlore.dev>
In-Reply-To: <55807@nixpkgs.nixlore.dev>
References: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-463959647
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next to `device`, try `options = [ "uid=1000" "gid=1000" "dmask=007" "fmask=117" ];` with your desired uid and gid.

Everything is mounted as root (Linux works this way because it would be insecure otherwise); you're running into something specific to NTFS/FAT32 partitions, which do not have uid/gid owners attached to files. The mount options I listed set a non-root owner for everything; the fmask is a convenience for not having everything be executable.
