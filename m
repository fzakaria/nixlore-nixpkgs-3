From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: init at 6.3.6_1
Date: Tue, 30 Oct 2018 13:39:55 +0000
Message-ID: <49352.rc229308532@nixpkgs.nixlore.dev>
In-Reply-To: <49352@nixpkgs.nixlore.dev>
References: <49352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49352#discussion_r229308532
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -498,6 +498,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      fullName  = "University of Illinois/NCSA Open Source License";
>    };
>  
> +  nomachine6 = {

It's not worth adding it to the global licenses list since it won't be used by several packages.

Instead you may define the license in-line in the `meta` block of the package definition. [Here is](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/maxx/default.nix#L82) an example.
