From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing for multiple users
Date: Mon, 05 Nov 2018 17:18:05 +0000
Message-ID: <31826.c435957756@nixpkgs.nixlore.dev>
In-Reply-To: <31826@nixpkgs.nixlore.dev>
References: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826#issuecomment-435957756
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `services.syncthing` configures a system-wide service, with a dedicated user and all the related options iff `config.services.systemService` is true. You can still run any number of syncthing services on any users by setting `services.syncthing = true` and then running `systemctl --user start synthing`.

How can I accomplish that declaratively via `configuration.nix`?

I want to run a `syncthing` service for a handful of particular users, but not for all of them. Furthermore, I'd like those services to start at boot-time, i.e. not just when the users log in.

Is that possible with the current code?
