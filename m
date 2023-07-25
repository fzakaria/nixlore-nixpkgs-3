From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: support brightness control keys
Date: Tue, 25 Jul 2023 23:07:36 +0000
Message-ID: <60804.rc1274201995@nixpkgs.nixlore.dev>
In-Reply-To: <60804.rc1088858163@nixpkgs.nixlore.dev>
References: <60804@nixpkgs.nixlore.dev> <60804.rc1088858163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60804#discussion_r1274201995
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -17,11 +18,59 @@ in
> [...]
> +
> +            This is mainly useful for minimalistic (desktop) environments. You
> +            may want to leave this disabled if you run a feature-rich desktop
> +            environment such as KDE, GNOME or Xfce as those handle the
> +            brightness keys themselves. However, enabling brightness control
> +            with this setting makes the control independent of X, so the keys
> +            work in non-graphical ttys, so you might want to consider using this
> +            instead of the default offered by the desktop environment.

Do you mean adding a mention to actkbd?

For comparison, here is the current `sound.mediaKeys.enable` option description:

> Whether to enable volume and capture control with keyboard media keys.
>
> You want to leave this disabled if you run a desktop environment like KDE, Gnome, Xfce, etc, as those handle such things themselves. You might want to enable this if you run a minimalistic desktop environment or work from bare linux ttys/framebuffers.
>
> Enabling this will turn on `services.actkbd`.
