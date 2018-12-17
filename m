From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easystroke: init at unstable-2016-07-05
Date: Mon, 17 Dec 2018 18:40:45 +0000
Message-ID: <52424.rc242267661@nixpkgs.nixlore.dev>
In-Reply-To: <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
References: <52424@nixpkgs.nixlore.dev> <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52424#discussion_r242267661
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    (fetchpatch {
> +      # Fix build failure with libsignc++ version 2.5.1 or newer
> +      url = "https://github.com/thjaeger/easystroke/pull/9/commits/22b28d25bb696e37e73b4bc641439b3db9f564ed.patch";
> +      sha256 = "0dbsbvwqb9fmpihg86an5xmpq5is5721pdgw5hps06801vy5yg58";
> +    })
> +    (fetchpatch {
> +      # Remove abs(float) function that clashes with std::abs(float)
> +      url = "https://github.com/thjaeger/easystroke/commit/9e2c32390c5c253aade3bb703e51841748d2c37e.patch";

No need to quote the links.
