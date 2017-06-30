From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance unable to save gtk2 settings
Date: Fri, 30 Jun 2017 13:56:53 +0000
Message-ID: <26909.c312273941@nixpkgs.nixlore.dev>
In-Reply-To: <26909@nixpkgs.nixlore.dev>
References: <26909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26909#issuecomment-312273941
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like an upstream bug to me. Assuming that any of the paths in `$XDG_CONFIG_DIRS` is writeable is not correct (the default is `/etc/xdg` which is not user-writeable). The [XDG spec](https://standards.freedesktop.org/basedir-spec/basedir-spec-latest.html) reserves another environment variable for writes called `$XDG_CONFIG_HOME`.

What it should do is read the config from both `$XDG_CONFIG_DIRS` and `$XDG_CONFIG_HOME` and write to `$XDG_CONFIG_HOME`.
