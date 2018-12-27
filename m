From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Thu, 27 Dec 2018 15:21:04 +0000
Message-ID: <52654.rc244172158@nixpkgs.nixlore.dev>
In-Reply-To: <52654.patch.36b9c57d7178@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.patch.36b9c57d7178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r244172158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
> @@ -13,29 +12,46 @@
> [...]
> +  '';
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "The SyncServer server software, as used by Firefox Sync";
> +    homepage = "https://github.com/mozilla-services/server-syncstorage";
> +    platforms = platforms.unix;

```suggestion
```
This is set automatically by `buildPython*`.
