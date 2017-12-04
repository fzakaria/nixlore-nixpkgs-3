From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unpropagate gobjectIntrospection dependency from atk
Date: Mon, 04 Dec 2017 04:12:13 +0000
Message-ID: <32296.c348856307@nixpkgs.nixlore.dev>
In-Reply-To: <32296@nixpkgs.nixlore.dev>
References: <32296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32296#issuecomment-348856307
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the command that fails without `its` files is `msgfmt` from `gettext` — see its [NEWS](https://github.com/autotools-mirror/gettext/blob/981c523ddbd1462970335a1069573ca3bdd3df5e/NEWS#L19) — I think that `gettext` derivation is responsible either for populating `GETTEXTDATADIRS`, or, less likely, for propagating a build dependency that does nothing but populate `XDG_DATA_DIRS`.
