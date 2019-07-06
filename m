From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nscd: DynamicUser and other cleanups
Date: Sat, 06 Jul 2019 10:58:06 +0000
Message-ID: <64268.rc300828118@nixpkgs.nixlore.dev>
In-Reply-To: <64268.rc300584445@nixpkgs.nixlore.dev>
References: <64268@nixpkgs.nixlore.dev> <64268.rc300584445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268#discussion_r300828118
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -67,6 +55,9 @@ in
>          serviceConfig =
>            { ExecStart = "@${pkgs.glibc.bin}/sbin/nscd nscd";
>              Type = "forking";
> +            User = "nscd";
> +            DynamicUser = true;

Yes.  Any service started under `DynamicUser` must have either `libnss_systemd.so` in its `LD_LIBRARY_PATH` or have access to the `nscd` socket in order for `DynamicUser` to work.

My worry was because `nscd` itself doesn't access the socket it wouldn't work. But obviously `nscd` has `libnss_systemd.so` in `LD_LIBRARY_PATH` so it will indeed work.  
So indeed, it seems we can leave `DynamicUser = true` with no issues.


On a related note, I think you can drop the `User = nscd`  option by the way.    Because the service name is `nscd.service` and `DynamicUser = true`, systemd already automatically sets `User = nscd`
>  The user and group name to use may be configured via
> User= and Group= (see above). If these options are not used and
> dynamic user/group allocation is enabled for a unit, the name of
> the dynamic user/group is implicitly derived from the unit name. If
> the unit name without the type suffix qualifies as valid user name
>   it is used directly, otherwise a name incorporating a hash of it is
           used.
