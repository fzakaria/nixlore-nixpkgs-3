From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Sat, 16 Jan 2021 11:57:37 +0000
Message-ID: <85613.c761551653@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#issuecomment-761551653
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iv-nn awesome, looks great! I'll test it out in the next few days and see how it works on my end.

One thing I wanted to ask you about is what to do about initializing ruTorrent plugins? The problem is that plugins do not get loaded until you open the WebUI which is problematic for plugins like autotools. I currently run the `linuxserver/rutorrent` Docker image and what they do is execute `initplugins.php` on rtorrent startup.

See: https://github.com/linuxserver/docker-rutorrent/blob/5c56add7824f7199235fca6c7977567255a7126b/root/defaults/rtorrent.rc#L2

Maybe we could do something similar, but in the systemd service instead? I'll try it out and let you know.

As for rtorrent, If I'm not mistaken the changes will have to be part of a separate PR and certainly reviewed by rtorrent maintainers, so I would go ahead and open that in advance.
