From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Handbrake build on Darwin by turning off GUI support
Date: Fri, 12 Jul 2019 07:51:01 +0000
Message-ID: <63643.rc302865702@nixpkgs.nixlore.dev>
In-Reply-To: <63643.rc296444393@nixpkgs.nixlore.dev>
References: <63643@nixpkgs.nixlore.dev> <63643.rc296444393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63643#discussion_r302865702
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -14,20 +14,31 @@
> [...]
> +  # Darwin-specific
> +  AudioToolbox ? null,
> +  Foundation ? null,
> +  libobjc ? null,
> +  VideoToolbox ? null,
> +  # GTK. This is not available on Darwin, since libappindicator-gtk3 is not
> +  # supported there.
> +  useGtk ? !stdenv.isDarwin, wrapGAppsHook ? null,

> then I faced the problem that Handbrake still had a transitive dependency on systemd (which is not available on macOS). I’m not sure which of Handbrake’s dependencies introduced this transitive dependency 

This derivation needs to be found. Consider using `nix why-depends`.
