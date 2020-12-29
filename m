From: "davidism" <davidism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask patch reversion causing breakage in development mode
Date: Tue, 29 Dec 2020 00:58:14 +0000
Message-ID: <72345.c751909851@nixpkgs.nixlore.dev>
In-Reply-To: <72345@nixpkgs.nixlore.dev>
References: <72345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72345#issuecomment-751909851
X-GitHub-Login: davidism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth considering if this needs to work in the context of a system package manager like Nix. I might be misunderstanding, but Nix is intended to deploy working applications and manage system packages, not set up a development environment. The `flask run` command (and `app.run(...)`) should only be used in development, an installed application should not use it, and a system application shouldn't be using the `flask` command at all. Doubly so for running the reloader for a system application, I wouldn't expect the code to change, and if it did change presumably the package manager or init system is in charge of restarting the service.

Perhaps the `flask` entrypoint should be patched out since it wouldn't be useful for installed applications that *depend* on Flask?
