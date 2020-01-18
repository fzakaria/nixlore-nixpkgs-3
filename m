From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 crashes on startup when AppArmor is enabled
Date: Sat, 18 Jan 2020 10:38:00 +0000
Message-ID: <77968.c575886768@nixpkgs.nixlore.dev>
In-Reply-To: <77968@nixpkgs.nixlore.dev>
References: <77968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77968#issuecomment-575886768
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this might be the soft real-time security wrapper. Does it work if you comment this out:

https://github.com/NixOS/nixpkgs/blob/07b8ab4ff791dc8bcfeea643fd9a1fbedc534bbd/nixos/modules/services/x11/desktop-managers/gnome3.nix#L283-L299
