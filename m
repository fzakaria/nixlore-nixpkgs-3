From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM shows the nixbld users
Date: Thu, 06 Oct 2016 16:03:54 +0000
Message-ID: <19291.c252008827@nixpkgs.nixlore.dev>
In-Reply-To: <19291@nixpkgs.nixlore.dev>
References: <19291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19291#issuecomment-252008827
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should simply build lightdm with accountsservice support and enable `services.accounts-daemon` from the lightdm module.

Apart, this looks like a regression. We set hidden-users (and also hidden-shells) in lightdm/users.conf which should take care of it.

Can you check the contents of `/etc/lightdm/users.conf` ?
