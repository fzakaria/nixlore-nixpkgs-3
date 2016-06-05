From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Sun, 05 Jun 2016 12:35:57 +0000
Message-ID: <15906.c223810793@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-223810793
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, automatic rollback isn't something you'd want in all cases. I was thinking of an extra option for `nixos-rebuild switch`. Then again, it might also be possible without changes in `nixos-rebuild`, maybe something similar to `nixos-rebuild switch || nixos-rebuild switch --rollback`?
