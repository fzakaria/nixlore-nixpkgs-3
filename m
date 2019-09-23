From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mucommander: 0.9.2 -> 0.9.3-3
Date: Mon, 23 Sep 2019 09:10:21 +0000
Message-ID: <69280.rc327013276@nixpkgs.nixlore.dev>
In-Reply-To: <69280.rc326993685@nixpkgs.nixlore.dev>
References: <69280@nixpkgs.nixlore.dev> <69280.rc326993685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69280#discussion_r327013276
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mucommander/default.nix b/pkgs/applications/misc/mucommander/default.nix
> @@ -1,21 +1,23 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "mucommander";
>      repo = "mucommander";
> -    rev = version;
> -    sha256 = "1fvij0yjjz56hsyddznx7mdgq1zm25fkng3axl03iyrij976z7b8";
> +    rev = "${version}-${patch}";
> +    sha256 = "13yks3lalla4jpbl9qnvi4swmp049yibga1kmqpbjda08adi4cn1";

Yes, you're right. I was tripped by the fact that I had used tag 0.9.3 before realizing they released patch versions, like 0.9.3-1 and so forth.

Also, they released 0.9.3-3, but the version inside the build.gradle file says 0.9.4... yuck.

I'll fix this.
