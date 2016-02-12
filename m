From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix service: implement DNS blacklist support
Date: Fri, 12 Feb 2016 03:15:03 +0000
Message-ID: <12725.c183160310@nixpkgs.nixlore.dev>
In-Reply-To: <12725@nixpkgs.nixlore.dev>
References: <12725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12725#issuecomment-183160310
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found an error when I tried to deploy this onto a newly-created nixos EC2 instance.  I didn't see it before because older copies of `/var/postfix/conf` were sticking around between `nixops deploy`s.  Fixed to use `/etc/postfix/` instead in 40c7d55.  :-/
