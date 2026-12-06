From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk: init module
Date: Sun, 06 Dec 2026 18:14:42 +0000
Message-ID: <598289.rc4818097982@nixpkgs.nixlore.dev>
In-Reply-To: <598289.patch.dbb68ff83e2d@nixpkgs.nixlore.dev>
References: <598289@nixpkgs.nixlore.dev> <598289.patch.dbb68ff83e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598289#discussion_r4818097982
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206181442.9Jly7bHmU9maQs0_1eDUPPRfrFxRi5u3aKT0-Qeivws@z>

> diff --git a/nixos/modules/programs/rustdesk.nix b/nixos/modules/programs/rustdesk.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    hardware.uinput.enable = lib.mkIf cfg.uinput.enable true;
> +
> +    environment.sessionVariables = lib.mkIf cfg.gstreamer.enable {
> +      GST_PLUGIN_SYSTEM_PATH_1_0 = lib.mkDefault gstreamerPluginPath;

Will this mess up other plugins using gstreamer
