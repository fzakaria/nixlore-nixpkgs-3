From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgrey: init at 1.36
Date: Fri, 30 Sep 2016 12:37:35 +0000
Message-ID: <18452.c250733786@nixpkgs.nixlore.dev>
In-Reply-To: <18452@nixpkgs.nixlore.dev>
References: <18452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18452#issuecomment-250733786
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, it will only matter in failover, because the worst result of nuking postgrey's db should be that some emails would be delivered with more delay (those that would already get through the greylisting, had postgrey remembered them).
OTOH, it would be very irritating to have to `chown -R` the var directory after having transferred it, and I think it's worth guarding that case.
**EDIT**: Privacy is a concern as well, because postgrey saves the full text of emails, I think.
**EDIT2**: Also: could a dynamic uid/gid change due to a `nixos-rebuild switch`? If so, postgrey most definitely needs static ones.
