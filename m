From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing for multiple users
Date: Mon, 05 Nov 2018 23:48:17 +0000
Message-ID: <31826.c436079021@nixpkgs.nixlore.dev>
In-Reply-To: <31826@nixpkgs.nixlore.dev>
References: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826#issuecomment-436079021
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no option to control user services declaratively afaik. You can enable a service for a certain user by symlinking the syncthing unit file like this: 

    ln -s /run/current-system/etc/systemd/user/syncthing.service $XDG_CONFIG_HOME/systemd/user/default.target.wants

this should make the default.target depend on syncthing so it will be started on login.  I'm not sure about starting at boot, maybe with `loginctl enable-linger`.
