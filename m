From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-tools: set user/group when creating a pure layer
Date: Sun, 02 Jul 2017 06:03:33 +0000
Message-ID: <27017.rc125174191@nixpkgs.nixlore.dev>
In-Reply-To: <27017.patch.83fbc0f0359f@nixpkgs.nixlore.dev>
References: <27017@nixpkgs.nixlore.dev> <27017.patch.83fbc0f0359f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27017#discussion_r125174191
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -297,7 +298,7 @@ rec {
>      # How much disk to allocate for the temporary virtual machine.
>      diskSize ? 1024,
>      # Commands (bash) to run on the layer; these do not require sudo.
> -    extraCommands ? ""
> +    extraCommands ? "", uid ? 0, gid ? 0

Looks like these ones aren't used.
