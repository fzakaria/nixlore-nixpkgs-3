From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/icingaweb2: Replace most options with toINI
Date: Sun, 24 Mar 2019 14:34:43 +0000
Message-ID: <57716.c475965064@nixpkgs.nixlore.dev>
In-Reply-To: <57716@nixpkgs.nixlore.dev>
References: <57716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57716#issuecomment-475965064
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse No - this doesn't work either. Trust me, if it was possible easily, I would have done it. Ini files neither have a way to include other files nor a way to execute arbitrary code. What you recommend is probably something like using `sed` to place the password into the configuration file - perhaps in the `PreStart` of the php-fpm pool. This requires a lot of code, makes the the entire module more unclear, and solves a problem that doesn't even exist when using the non-nix way (`resources = null;`) to specify the resources. I even mentioned the problem with the password in the documentation of the option, so people will be aware about the problem. The only sane solution is adding `passwordFile` support to the upstream icingaweb2, but I don't have time for that.
