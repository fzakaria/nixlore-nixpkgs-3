From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] owncloud-client6: init at 6.0.3
Date: Tue, 22 Dec 2026 18:20:01 +0000
Message-ID: <605954.rc5021897136@nixpkgs.nixlore.dev>
In-Reply-To: <605954.patch.9ecf4d5cdf35@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev> <605954.patch.9ecf4d5cdf35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954#discussion_r5021897136
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222182001.wwiJCVFT4AJqqr5OMLhW_6z-VqcvYtoqZO7z263MdMU@z>

> diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +      This package tracks the 6.x series. From version 7, the client
> +      only supports ownCloud Infinite Scale (oCIS); version 6 is the
> +      last series that works with ownCloud Classic (10.x) servers.
> +      Use pkgs.owncloud-client if you only connect to oCIS.
> +    '';
> +    homepage = "https://owncloud.org";
> +    changelog = "https://github.com/owncloud/client/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/owncloud/client/releases/tag/v${finalAttrs.version}";
```
