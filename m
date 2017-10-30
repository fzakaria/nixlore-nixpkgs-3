From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build vagrant from source
Date: Mon, 30 Oct 2017 08:48:05 +0000
Message-ID: <30952.rc147641742@nixpkgs.nixlore.dev>
In-Reply-To: <30952.patch.8c3553b88dff@nixpkgs.nixlore.dev>
References: <30952@nixpkgs.nixlore.dev> <30952.patch.8c3553b88dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30952#discussion_r147641742
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -1,147 +1,64 @@
> [...]
> +      name = "vagrant-backport-virtualbox-5.2-support.diff";
> +      url = "https://github.com/hashicorp/vagrant/commit/7d73af5637de41f1e53b8f1ef2ea9baf76842dfb.diff";
> +      sha256 = "0dv80fmfrib8gj8priiqa9b2d5mrkgk7c3jbs97xxjwh5xga9sil";
> +    })
> +  ];
> +
> +  postInstall = let
> +    # Why is this 2.3.0 and not ${ruby.version}?

yes, why is this hard-coded?
