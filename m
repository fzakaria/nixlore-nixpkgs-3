From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx serving nix store paths sets last-modified header to unix+1 timestamp
Date: Thu, 01 Feb 2018 02:10:26 +0000
Message-ID: <25485.c362135520@nixpkgs.nixlore.dev>
In-Reply-To: <25485@nixpkgs.nixlore.dev>
References: <25485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25485#issuecomment-362135520
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for finding this.  I've been having issues with broken caching on my nginx/nixos server.  Even when the files on the server were updated (files in the nix store), the browser was told that no change had happened.

If I'm understanding this correctly, since nginx's etags are based on filesystem modification time; you can't have proper cache invalidation (ie. it will always send 304 not modified).  Or is there a workaround?
