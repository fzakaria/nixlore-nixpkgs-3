From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Sat, 13 Oct 2018 21:26:56 +0000
Message-ID: <42075.c429576608@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-429576608
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that Steam package and Lutris both use `chrootenv`, which doesn't stack because, I think, Linux user namespaces do not. I might be wrong about that, however here's a similar situation with Flatpak + Docker: https://github.com/flatpak/flatpak/issues/1326

There might be intricate ways of dealing with this issue (making `buildFHSUserEnv` stack, rather; making all dirs in container's `/` read-writable, detecting stacking attempt in wrapper script and appending to existing container's FS instead of trying to create a new one), but can't really come up with any quick fixes.
