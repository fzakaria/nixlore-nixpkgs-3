From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetworkManager VPN plugins are broken on master (and 18.09)
Date: Wed, 19 Sep 2018 19:47:01 +0000
Message-ID: <46901.c422934494@nixpkgs.nixlore.dev>
In-Reply-To: <46901@nixpkgs.nixlore.dev>
References: <46901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46901#issuecomment-422934494
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the previously installed name files were legacy, [only installed with nm-glib](https://gitlab.gnome.org/GNOME/NetworkManager-openvpn/blob/0e98a6a44c41df98b395be50ca262286c95a7532/Makefile.am#L354-367). The new files are [substituted](https://gitlab.gnome.org/GNOME/NetworkManager-openvpn/blob/0e98a6a44c41df98b395be50ca262286c95a7532/Makefile.am#L377-380) with `NM_PLUGIN_DIR_NAME_FILE`, which is set [here](https://gitlab.gnome.org/GNOME/NetworkManager-openvpn/blob/0e98a6a44c41df98b395be50ca262286c95a7532/configure.ac#L141-147). You need to add `--enable-absolute-paths` to `configureFlags`.
