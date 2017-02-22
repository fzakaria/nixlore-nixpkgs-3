From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 22 Feb 2017 23:36:34 +0000
Message-ID: <22764.rc102603462@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r102603462
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/replace-modules.xml b/nixos/doc/manual/development/replace-modules.xml
> @@ -0,0 +1,48 @@
> [...]
> +        xml:id="sec-replace-modules">
> +
> +<title>Replace Modules</title>
> +
> +<para>It's also possible to disable modules, removing the option
> +  declarations and config implementation defined within that file.
> +  This can be used to import a set of modules from another channel
> +  while keeping the rest of the system on a stable release.</para>

nit: This is actually a really valid use case.  I suggest you add an additional 4 lines example which just does that assuming that `nixos-rebuild` is used with an extra `-I custom-nixos=/home/dev/nixos-custom/nixos` command line argument.
