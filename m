From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: Separate profiles
Date: Sun, 17 Dec 2017 22:05:02 +0000
Message-ID: <32776.rc157381457@nixpkgs.nixlore.dev>
In-Reply-To: <32776.patch.28bbc723d3a3@nixpkgs.nixlore.dev>
References: <32776@nixpkgs.nixlore.dev> <32776.patch.28bbc723d3a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32776#discussion_r157381457
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles b/nixos/modules/profiles
> @@ -0,0 +1 @@
> +../profiles/

Is this a symlink? One thing to note is nixpkgs currently has no symlinks, and it may be worth a bit of effort to keep it that way. I've considered adding a check for this in Ofborg, because symlinks can evade some of the restricted evaluation settings.
