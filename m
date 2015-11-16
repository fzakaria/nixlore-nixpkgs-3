From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsnapshot service: Avoid package rebuild, create+use /etc/rsnapshot.conf
Date: Mon, 16 Nov 2015 04:24:12 +0000
Message-ID: <10988.c156911585@nixpkgs.nixlore.dev>
In-Reply-To: <10988@nixpkgs.nixlore.dev>
References: <10988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10988#issuecomment-156911585
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij as this patch still respects the `package` attribute, you can just override that if you really want a separate package built. Although, you could just use the `-c cfgfile` argument to the `rsnapshot` command if you want to use a non-standard location.

@aristidb Not sure why it wasn't working for me, I don't have the default `rsnapshot` package added anywhere else. Rebuilding it is definitely trivial, but it also seems really pointless - if avoiding `/etc/` is beneficial, we can pass in the `/nix/store` config file as an argument in the crontab line. This would also be more in line with how other NixOS service implementations work, as they generally either use the standard config file location or are passed the location on the command line.
