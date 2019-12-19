From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Thu, 19 Dec 2019 20:55:22 +0000
Message-ID: <76063.rc360112526@nixpkgs.nixlore.dev>
In-Reply-To: <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360112526
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,218 @@
> [...]
> +          if this option is set directly, most other xidlehook options have no effect.
> +          This is done to maintain drop-in compatibility with the xautolock module
> +          for folks that already have xautolock set up the way they like it.
> +          If you don't have an existing xautolock config, you may prefer the
> +          simplicity of xidlehook's one-list-of-timers interface.
> +       '';
> +        default =
> +          (optional cfg.enableNotifier {

Please set this via `mkDefault` in the `config` block. Otherwise you'd always have to rebuild the manual when changing one of those options.
