From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nscd: DynamicUser and other cleanups
Date: Fri, 05 Jul 2019 08:30:34 +0000
Message-ID: <64268.rc300588884@nixpkgs.nixlore.dev>
In-Reply-To: <64268.rc300584445@nixpkgs.nixlore.dev>
References: <64268@nixpkgs.nixlore.dev> <64268.rc300584445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268#discussion_r300588884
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

In theory, `DynamicUser` should only work when `nscd` is on, as `nscd` dispatches to the correct `nss_systemd.so` .  So this indeed sounds like something that is not gonna work, given that `nscd` is not running when `nscd` is starting up :P

However, note I think that `nscd` bypasses delegating to `nscd` when doing any `nss` related syscalls itself (for good reason; otherwise it would end up in an endless loop), so maybe  all the `nss` related syscalls in the `nscd` binary hit the same codepath as requests from others programs that go through the `nscd` socket? Because in that case, this will work.

Non of this is documented so we could find out by reading the C source code... Or just disable `DynamicUser` for `nscd` so that we're on the safe side.
