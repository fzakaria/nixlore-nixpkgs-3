From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup tahoe module
Date: Mon, 26 Jun 2017 17:34:06 +0000
Message-ID: <25271.rc124071361@nixpkgs.nixlore.dev>
In-Reply-To: <25271.patch.caf0e76af2ac@nixpkgs.nixlore.dev>
References: <25271@nixpkgs.nixlore.dev> <25271.patch.caf0e76af2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25271#discussion_r124071361
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
> @@ -237,22 +237,22 @@ in
>                # arguments to $(tahoe start). The node directory must come first,
>                # and arguments which alter Twisted's behavior come afterwards.
>                ExecStart = ''
> -                ${settings.package}/bin/tahoe start ${nodedir} -n -l- --pidfile=${pidfile}
> +                ${settings.package}/bin/tahoe start "${nodedir}" -n -l- --pidfile="${pidfile}"

If `nodedir` or `pidfile` include `"` or `$`, this still won't be interpreted correctly.  If we really want to fix this properly, I think it would be better to use [`escapeShellArg`](https://github.com/NixOS/nixpkgs/blob/a9ba1e101e0eb59dc0292790604b4e90c347eafa/lib/strings.nix#L212) in the Nix interpolation, e.g.: 
`${lib.escapeShellArg pidfile}` (without double-quotes around it, and assuming lib is in scope).  I'm not sure if it's worth the verbosity, but that would be the most solid way to do it.
