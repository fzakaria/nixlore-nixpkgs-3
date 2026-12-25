From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2: fix build
Date: Fri, 25 Dec 2026 17:20:33 +0000
Message-ID: <607176.rc5056261022@nixpkgs.nixlore.dev>
In-Reply-To: <607176.patch.51efa731bbb2@nixpkgs.nixlore.dev>
References: <607176@nixpkgs.nixlore.dev> <607176.patch.51efa731bbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607176#discussion_r5056261022
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n2/n2/cargo-build-dir-layout-v2.patch b/pkgs/by-name/n2/n2/cargo-build-dir-layout-v2.patch
> @@ -0,0 +1,17 @@
> [...]
> +         .expect("test binary directory")
> +         .parent()
> ++        .expect("fingerprint directory")
> ++        .parent()
> ++        .expect("crate directory")
> ++        .parent()
> ++        .expect("build directory")
> ++        .parent()

should this go back upstream?
