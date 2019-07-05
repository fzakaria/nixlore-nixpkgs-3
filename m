From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nscd: DynamicUser and other cleanups
Date: Fri, 05 Jul 2019 17:57:29 +0000
Message-ID: <64268.rc300761308@nixpkgs.nixlore.dev>
In-Reply-To: <64268.rc300584445@nixpkgs.nixlore.dev>
References: <64268@nixpkgs.nixlore.dev> <64268.rc300584445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268#discussion_r300761308
X-GitHub-Login: jameysharp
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

glibc always has to be able to answer passwd queries and such whether nscd is running or not. How does it know? It tries opening the socket that nscd listens on, and if that fails, it does the lookup itself. (There's also a glibc-internal function which nscd itself calls to prevent even checking for the socket, as you noted.)

So this works fine: systemd does the lookup of a user and group named `nscd` before it has started the service, the socket doesn't work, so glibc falls back to having `libnss_files.so` handle the query in-process. If you want to configure a static user for nscd, you can do it in `/etc/passwd` and systemd will find it.

Also: any code in the `systemd` package doesn't need nscd to find its own nsswitch modules, because they're already in its library path. So without nscd, systemd would only get the wrong answers for these passwd/group lookups on systems configured with nsswitch modules that are neither the glibc builtins nor systemd's extras.

That means the real constraint here is that you can't override this `DynamicUser` setting by defining an `nscd` user in LDAP, Google OS Login, etc. Maybe that's worth documenting, but it's really a nonsense thing to even try doing...

This does make me want to try getting the username `nscd` on some large LDAP-based network somewhere and see how much I can break though. :smiling_imp:
