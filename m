From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Thu, 14 Nov 2019 12:01:18 +0000
Message-ID: <72889.rc346273649@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc343185422@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc343185422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r346273649
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> [...]
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          This option enables a systemd socket unit that listens on the
> +          well-known address used by lorri, a nix-shell replacement for project
> +          development. When a lorri client connects to the socket, systemd
> +          starts the lorri daemon as a service.

Here’s my thinking:

The user needs the following information (in prioritized order):
* what is enabled (the lorri daemon)
* what lorri is (mostly for good grepp-ability in the manual, people searching for `nix-shell` for example)
* That it’s socket-activated (optional what socket activation is).

You can leave out `This option` (because it’s trivially true), and if you reorder by the priority above it becomes what I suggested :)
Oh, you can also leave out `well-known address`, because that’s implied by socket activation.
