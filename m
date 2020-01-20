From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Mon, 20 Jan 2020 09:01:40 +0000
Message-ID: <75680.rc368430667@nixpkgs.nixlore.dev>
In-Reply-To: <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r368430667
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
> @@ -1,5 +1,6 @@
>  { pkgs, lib }:
>  
>  lib.makeScope pkgs.newScope (self: with self; {
> -  xapps = callPackage ./xapps {};
> +  cjs = callPackage ./cjs { };

What about something like:

```suggestion
  # This is insecure but we still want Hydra to build it.
  unstafeCjsDoNotUse = callPackage ./cjs { };
  cjs = unstafeCjsDoNotUse // {
    meta = unstafeCjsDoNotUse.meta // {
      knownVulnerabilities = [
        "The SpiderMonkey runtime was extracted from Firefox 52, which EOL’d on September 5, 2018."
      ];
    };
  };

```
