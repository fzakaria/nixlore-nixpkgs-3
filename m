From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Fri, 15 May 2020 18:03:12 +0000
Message-ID: <87895.c629401078@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-629401078
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/99efa7c85c8835127c1c65d69665f74f5aaf1a03/pkgs/applications/networking/browsers/firefox/wrapper.nix#L127-L129
Is equivalent to setting MOZ_ENABLE_WAYLAND and predates it. We still can't use the one you mentioned in the wrapper as the esr version we ship doesn't support that yet. Would love to know why @colemickens thinks the GDK backend selection is wrong and we should not do it. Last time I read the firefox source it was equivalent.
