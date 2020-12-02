From: "jamesluke" <jamesluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Wed, 02 Dec 2020 23:39:10 +0000
Message-ID: <6860.c737561559@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-737561559
X-GitHub-Login: jamesluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the release of v1.2.4 on 19 Oct, alsa-lib gained official support for an `ALSA_PLUGIN_DIR` runtime environment variable. It was added in [this commit](https://github.com/alsa-project/alsa-lib/commit/8580c081c25678d11278efcb61bd15cf44d0a225), following [this discussion](https://github.com/alsa-project/alsa-lib/issues/82) with some Guix folks.

Note that this environment variable only supports a single directory, unlike the (effectively unused?) alsa-plugin-conf-multilib.patch which provided a plural `ALSA_PLUGIN_DIRS` environment variable.

One nice effect is that we don't have to patch alsa-libs any more.

Thoughts on how to best take advantage of the new feature?
