From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet: not working in taffybar
Date: Tue, 07 Aug 2018 21:35:05 +0000
Message-ID: <43836.c411210294@nixpkgs.nixlore.dev>
In-Reply-To: <43836@nixpkgs.nixlore.dev>
References: <43836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43836#issuecomment-411210294
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> plus making sure that I start an instance of status-notifier-watcher before taffybar goes looking for it.

@benley ahh yes, This is something I do as well using systemd.

It turns out that in some cases you also need to make sure that you only start things that are going to generate icons AFTER taffybar has started, because they will only register their icons if it is determined that a host is in fact present.
