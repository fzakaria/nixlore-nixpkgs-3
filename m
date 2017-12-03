From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Init Centos 7.4 vmTools diskImage
Date: Sun, 03 Dec 2017 16:58:49 +0000
Message-ID: <32278.rc154529795@nixpkgs.nixlore.dev>
In-Reply-To: <32278.patch.b1ec502c1e9c@nixpkgs.nixlore.dev>
References: <32278@nixpkgs.nixlore.dev> <32278.patch.b1ec502c1e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32278#discussion_r154529795
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1322,6 +1322,19 @@ rec {
> [...]
>        packages = commonCentOSPackages ++ [ "procps-ng" ];
>      };
> +
> +    centos74x86_64 = rec {
> +      name = "centos-7.4-x86_64";
> +      fullName = "CentOS 7.4 (x86_64)";
> +      # N.B. Switch to vault.centos.org when the next release comes out
> +      urlPrefix = http://mirror.centos.org/centos-7/7.4.1708/os/x86_64;

I'm not sure what the NixPkg convention is for handling these sorts of things is.  When CentOS > 7.4 comes out, this URL is going to be moved to their permanent vault; and even though this upstream image is immutable they [haven't put it in the vault yet](http://vault.centos.org/7.4.1708/os/), because it's the most recent snapshot release.  

When it does move I can update the pkg expression, but older checkouts of NixPkgs will be broken.  Is that an OK compromise or should we let this PR sit until we have a vaulted url in ~1 year?
