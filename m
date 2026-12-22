From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client6: init at 6.0.3
Date: Tue, 22 Dec 2026 18:14:46 +0000
Message-ID: <605954.rc5021833269@nixpkgs.nixlore.dev>
In-Reply-To: <605954.patch.bab90e2a0030@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev> <605954.patch.bab90e2a0030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954#discussion_r5021833269
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222181446.9JYJvX8-ho4xxszKANDiNi4u9zaMCRyiug5T6Dz0jcU@z>

> diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  libsecret,
> +  libre-graph-api-cpp-qt-client,
> +  kdsingleapplication,
> +  ## darwin only
> +  libinotify-kqueue,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
When possible, we try to use this pattern instead of `rec` because it works more nicely with super custom overrides.
