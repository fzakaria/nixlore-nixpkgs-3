From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: init at 0.4.0
Date: Sat, 09 Jun 2018 17:25:27 +0000
Message-ID: <41726.c395985562@nixpkgs.nixlore.dev>
In-Reply-To: <41726@nixpkgs.nixlore.dev>
References: <41726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41726#issuecomment-395985562
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gerschtli It looks like it is missing inotify. I don't know if that exists on Darwin. Are you expecting `dwm-status` to work on Darwin? If you aren't you could do 
```
platforms = platforms.linux
```
If it `dwm-status` works without inotify, you could turn off inotify on Darwin, maybe like https://github.com/NixOS/nixpkgs/blob/77645d6a018a627f9380bbd689431664638b43d3/pkgs/applications/networking/p2p/transmission/default.nix#L25
