From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mistral-vibe: 3.2.2 -> 3.2.7
Date: Fri, 18 Dec 2026 12:49:26 +0000
Message-ID: <602610.rc4977582480@nixpkgs.nixlore.dev>
In-Reply-To: <602610.patch.6207a835a197@nixpkgs.nixlore.dev>
References: <602610@nixpkgs.nixlore.dev> <602610.patch.6207a835a197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602610#discussion_r4977582480
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218124926.jzNz-oBC18ieo4DI8XUC58sYSv27JbmD4Esvmd80dvw@z>

> diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
> @@ -15,29 +15,34 @@
> [...]
>    patches = [
>      # os.nice() fails with EPERM in the sandbox
>      ./tolerate-unavailable-nice.patch
>    ];
>  
> -  postPatch =
> +  postPatch = ''
>      # The e2e tests expect the `vibe` executables to sit next to the Python interpreter

Please, leave the comments out of Nix strings.
