From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-with-plugins: fix ibus-setup
Date: Fri, 10 Nov 2017 02:25:12 +0000
Message-ID: <31458.c343356105@nixpkgs.nixlore.dev>
In-Reply-To: <31458@nixpkgs.nixlore.dev>
References: <31458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31458#issuecomment-343356105
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to avoid patching, you can just write `exec $NIX_IBUS_SETUP_PATH` into the original `ibus-setup`.

For the record, I have discovered that `ibus-setup` is only referenced by `libexec/ibus-ui-gtk3`, which is only referenced by `share/ibus/component/gtkpanel.xml`, which is only referenced by its directory in `IBUS_COMPONENT_PATH`, which is a colon separated list of directories; but I was not able to use this information to simplify the solution.
