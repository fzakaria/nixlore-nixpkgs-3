From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing.nix: Sandbox the systemd service.
Date: Tue, 21 Jan 2020 20:15:05 +0000
Message-ID: <78134.rc369220398@nixpkgs.nixlore.dev>
In-Reply-To: <78134.rc369210571@nixpkgs.nixlore.dev>
References: <78134@nixpkgs.nixlore.dev> <78134.rc369210571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78134#discussion_r369220398
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -484,6 +484,24 @@ in {
> [...]
> +          ProtectControlGroups = true;
> +          ProtectHostname = true;
> +          ProtectKernelModules = true;
> +          ProtectKernelTunables = true;
> +          RestrictNamespaces = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          CapabilityBoundingSet = [

There are ~40 capabilities.

While I'm pretty sure we don't want to use some of them, I'm unsure about some other and fear I'm going to break the service in unexpected ways.

Since the test coverage here is close to 0, I'd like to start collecting the low hanging fruit by blocking the obvious worst offenders.

Maybe somebody else will be either familiar enough with the syncthing codebase either patient enough to test the capabilities one by one.
