From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing for multiple users
Date: Sun, 19 Nov 2017 18:36:51 +0000
Message-ID: <31826.c345539002@nixpkgs.nixlore.dev>
In-Reply-To: <31826@nixpkgs.nixlore.dev>
References: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826#issuecomment-345539002
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.syncthing` configures a system-wide service, with a dedicated user and all the related options iff `config.services.systemService` is true. You can still run any number of syncthing services on any users by setting `services.syncthing = true` and then running `systemctl --user start synthing`.
