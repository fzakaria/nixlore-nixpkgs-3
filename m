From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.localthings: 0.41.0 -> 0.42.0
Date: Sun, 27 Dec 2026 20:26:37 +0000
Message-ID: <604878.rc5068310912@nixpkgs.nixlore.dev>
In-Reply-To: <604878.rc5067753737@nixpkgs.nixlore.dev>
References: <604878@nixpkgs.nixlore.dev> <604878.rc5067753737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604878#discussion_r5068310912
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/localthings/package.nix b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
> @@ -2,45 +2,44 @@
>    buildHomeAssistantComponent,
>    cbor2,
>    fetchFromGitHub,
> +  home-assistant,
> +  homeassistant,

While this was already merged, I wany to add info for future clarity.

One of these is the python package itself, the other one is the top-level home-assistant package that contains some utility functions and python dependency mappings for each component. The tests import stuff from the `recorder` component so I added all dependencies of recorder here.
