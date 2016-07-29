From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: add syncthing-inotify
Date: Fri, 29 Jul 2016 02:55:20 +0000
Message-ID: <17320.c236082302@nixpkgs.nixlore.dev>
In-Reply-To: <17320@nixpkgs.nixlore.dev>
References: <17320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17320#issuecomment-236082302
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly tested it in a vm and seems to work: the user services `syncthing.service`, `syncthing-inotify.service` along with the system-wide versions`syncthing@multi-user.service` and `syncthing-inotify@multi-user.service` run fine. I also tested that inotify correctly picks up the changes in `Sync`.
However I don't understand the point of the `@.service`: there should be no conflict with the user service, they are completely separated. The symbol is intended to pass arguments to the service (like the user name) when you enable imperatively the service with `systemctl enable service@foo` but this is impossible on NixOs, or is it? It can be used to run multiple "system-wide" imstances but it's essentially the same thing as enabling the user services, right?
