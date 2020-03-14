From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 06:57:11 +0000
Message-ID: <82537.rc392563307@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392561322@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392561322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392563307
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,59 @@
> [...]
> +        RuntimeDirectory = "tailscale";
> +        RuntimeDirectoryMode = 755;
> +
> +        StateDirectory = "tailscale";
> +        StateDirectoryMode = 750;
> +
> +        User = "root";
> +        Group = "root";

Yeah, I think we can remove these. I set them explicitly in the upstream systemd unit because I wanted to be explicit, and also as a reminder to lock it down more and run as !root someday :).

But this was before we had an OSS bug tracker. Now Tailscale has a bug for systemd improvements (https://github.com/tailscale/tailscale/issues/77), so we can remove these. I'll remove them from upstream as well, so that these units stay in sync.
