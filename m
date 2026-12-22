From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client6: init at 6.0.3
Date: Tue, 22 Dec 2026 18:16:43 +0000
Message-ID: <605954.rc5021857106@nixpkgs.nixlore.dev>
In-Reply-To: <605954.patch.4e9d6a0d7cae@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev> <605954.patch.4e9d6a0d7cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954#discussion_r5021857106
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222181643.a0Xckvwz3FDn3fzeXIx89AV5k5WwMNtBorQ3hX_nnOc@z>

> diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  kdePackages,
> +  # buildInputs
> +  sqlite,
> +  libsecret,
> +  libre-graph-api-cpp-qt-client,
> +  kdsingleapplication,
> +  ## darwin only
> +  libinotify-kqueue,

```suggestion
  pkg-config,
  cmake,
  kdePackages,
  sqlite,
  libsecret,
  libre-graph-api-cpp-qt-client,
  kdsingleapplication,
  libinotify-kqueue,
```
This is closer to a nitpick, but I don't think these have to be labelled because the code makes it clear what goes where.
