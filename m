From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirection not working in gnome-boxes, missing PolicyKit file from spice-gtk?
Date: Thu, 19 Apr 2018 00:17:14 +0000
Message-ID: <39129.c382569032@nixpkgs.nixlore.dev>
In-Reply-To: <39129@nixpkgs.nixlore.dev>
References: <39129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39129#issuecomment-382569032
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The polkitdir path change was done by me in 82f626702314928c9c8f4ea309430e3aa0680d57, for make-based projects, using `$(out)` in the variable is acceptable solution (did the same e.g. in fe21f168572e7033257ddd83605a417ad3fa8954).

The path should be linked correctly with `security.polkit.enable = true;`.

I if is not, `spice-gtk` is probably not listed in `systemPackages`, maybe we need to add it to `gnome-boxes`’s `propagatedUserEnvPkgs`.
