From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.6.3 -> 1.7.0
Date: Sat, 20 Jul 2019 21:11:32 +0000
Message-ID: <65150.c513499537@nixpkgs.nixlore.dev>
In-Reply-To: <65150@nixpkgs.nixlore.dev>
References: <65150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65150#issuecomment-513499537
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon any Qt application that uses plugins needs to load these at runtime. It will look for plugins in some fixed path or following an env variable. So, qutebrowser will not run in a (pure) nix-shell or from `result/bin/qutebrowser` without being wrapped. If it does it's probably because it picked up impurities from your profile, because you have qutebrowser installed.

I think (I have not tried it yet) `wrapQtAppsHook` automatically set QT_PLUGIN_PATH and QML2_IMPORT_PATH so you don't have to specify all the plugins (see bbefa951e706823b3455f02d4ef4e071d669244a).
