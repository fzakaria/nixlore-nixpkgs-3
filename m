From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-*-plugin icon-theme.cache problems
Date: Tue, 17 Apr 2018 13:30:20 +0000
Message-ID: <39057.c381992805@nixpkgs.nixlore.dev>
In-Reply-To: <39057@nixpkgs.nixlore.dev>
References: <39057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39057#issuecomment-381992805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann, yes, but we have no way for expressions to actually declare those runtime dependency (except for `propagatedUserEnvPkgs` but that relies on `environment.pathsToLink` and variables being properly set.)

Most meson projects do not create the cache/index files when `DESTDIR` environment variable is set. We would have to add a manual gsettings schema compilation, though, since it would be disabled by that as well.

Instead of symlinking we could also wrap the program to stop when run inside `mkDerivation` or something.
