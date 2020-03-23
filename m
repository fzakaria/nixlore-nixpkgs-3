From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailscale: init at 0.97-0 [20.03 backport]
Date: Mon, 23 Mar 2020 18:53:54 +0000
Message-ID: <82827.rc396683272@nixpkgs.nixlore.dev>
In-Reply-To: <82827.rc396656916@nixpkgs.nixlore.dev>
References: <82827@nixpkgs.nixlore.dev> <82827.rc396656916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82827#discussion_r396683272
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule rec {
> +  pname = "tailscale";
> +  version = "v0.97";
> +
> +  src = fetchFromGitHub {
> +    owner = "tailscale";
> +    repo = "tailscale";
> +    rev = "v0.97";

Woops, adding your suggested change resolved this.

To your other question: the version adjust isn't in master yet. I'll queue up a PR to do that as well. The version+rev change is a no-op on the built binaries though, since the v0.97 tag references the commit hash we used in the initial commit to unstable.
