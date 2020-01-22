From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Wed, 22 Jan 2020 21:45:58 +0000
Message-ID: <74316.rc369821029@nixpkgs.nixlore.dev>
In-Reply-To: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r369821029
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-nspawn-options.nix b/nixos/tests/systemd-nspawn-options.nix
> @@ -0,0 +1,48 @@
> [...]
> +      $conf =~ /Bind=\/tmp/ or die;
> +      $conf =~ /TemporaryFileSystem=\/tmpfs/ or die;
> +      $conf =~ /TemporaryFileSystem=\/var\/tmp:mode=700/ or die;
> +      $conf =~ /Inaccessible=\/home/ or die;
> +      $conf =~ /Inaccessible=\/root/ or die;
> +      $conf =~ /OverlayReadOnly=\/lib:\/usr\/lib64:\/lib64/ or die;
> +      $conf =~ /Overlay=\+\/var::\/var/ or die;
> +      $conf =~ /ReadOnly=false/ or die;

As we boot into a VM here, those tests usually serve as integration tests, so I'd prefer to see some kind of test here which actually checks if nspawn machines properly start up (for inspiration you might have a look at `nixos/tests/containers-*.nix`).
