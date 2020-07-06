From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjournalctl: init at 0.6.2
Date: Mon, 06 Jul 2020 00:35:41 +0000
Message-ID: <78815.rc449937595@nixpkgs.nixlore.dev>
In-Reply-To: <78815.patch.8cd1f275c11d@nixpkgs.nixlore.dev>
References: <78815@nixpkgs.nixlore.dev> <78815.patch.8cd1f275c11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78815#discussion_r449937595
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/qjournalctl/default.nix b/pkgs/applications/system/qjournalctl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "08qfcf5yrfzsis9gkawkhshwmmi0jqw8xv23925hqass4a2xz704";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace qjournalctl.pro --replace /usr/ $out/
> +  '';
> +
> +  nativeBuildInputs = [ qmake pkgconfig libssh ];

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
