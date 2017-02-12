From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Sun, 12 Feb 2017 23:40:14 +0000
Message-ID: <22634.c279263189@nixpkgs.nixlore.dev>
In-Reply-To: <22634@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#issuecomment-279263189
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I just pushed an overhaul of the PR using a systemd service.

I also added two features I had forgotten about: most importantly, the fact that if the number of bits asked for is changed, the DH parameters have to be rebuilt; and also trying to remove also now-empty directories after removing DH params from the config.

From an UI point of view, I added the `Before=[name].service` as advised, as it is really useful now that it's a systemd service, but I thought that it was not worth adding a dedicated option for overriding this, as it would increase boilerplate both in user code and in the module. Maybe someone would disagree with me on this point, though?

That said, I think the signal/noise ratio of the module is pretty good: it has 11 lines of documentation and 18 lines that would have to be duplicated between all TLS-supporting services for just 18 lines that qualify as non-trivial module-supporting interface (including the 8 lines of non-trivial option definitions).

What do you think about this renewed PR?
