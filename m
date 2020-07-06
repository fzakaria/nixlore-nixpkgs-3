From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjournalctl: init at 0.6.2
Date: Mon, 06 Jul 2020 00:41:49 +0000
Message-ID: <78815.rc449938311@nixpkgs.nixlore.dev>
In-Reply-To: <78815.patch.8cd1f275c11d@nixpkgs.nixlore.dev>
References: <78815@nixpkgs.nixlore.dev> <78815.patch.8cd1f275c11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78815#discussion_r449938311
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/qjournalctl/default.nix b/pkgs/applications/system/qjournalctl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "pentix";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "08qfcf5yrfzsis9gkawkhshwmmi0jqw8xv23925hqass4a2xz704";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace qjournalctl.pro --replace /usr/ $out/

It might be nice to have this configurable through `makeFlags` like here: https://github.com/corrados/jamulus/pull/247
