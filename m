From: "csingley" <csingley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/rtorrent: add rtorrent tmux service (user and system)
Date: Fri, 27 Oct 2017 14:24:24 +0000
Message-ID: <30850.c339986248@nixpkgs.nixlore.dev>
In-Reply-To: <30850@nixpkgs.nixlore.dev>
References: <30850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30850#issuecomment-339986248
X-GitHub-Login: csingley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the rtorrent devs have merged a patch to run rtorrent as a headless daemon, accessible only via XML-RPC not CLI:

https://github.com/rakshasa/rtorrent/pull/446

This would be a better candidate, allowing systemd to manage the service directly and saving all this jiggery-pokery of operating through tmux.  I'll withdraw the PR and wait for the release of 0.9.7.
