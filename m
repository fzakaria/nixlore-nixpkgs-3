From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ACME certificates in Nginx: "At the moment you still have to restart Nginx after the ACME certs arrive."
Date: Mon, 11 Dec 2017 19:20:56 +0000
Message-ID: <30945.c350828968@nixpkgs.nixlore.dev>
In-Reply-To: <30945@nixpkgs.nixlore.dev>
References: <30945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30945#issuecomment-350828968
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb Just to be sure, are you letting Nix generate the relevant nginx config (via setting the `enableACME` option)? I ask because I had that problem for a while because I didn't know you had to do that, and enabling this seems to be what's supposed to cause nginx to reload when certs arrive. https://github.com/NixOS/nixpkgs/blob/41371512e2da3cf8d98d79fcca4649a976e9f52b/nixos/modules/services/web-servers/nginx/default.nix#L579-L594
