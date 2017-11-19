From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system: make switch-to-configuration script pure
Date: Sun, 19 Nov 2017 18:43:20 +0000
Message-ID: <31805.rc151873567@nixpkgs.nixlore.dev>
In-Reply-To: <31805.rc151873374@nixpkgs.nixlore.dev>
References: <31805@nixpkgs.nixlore.dev> <31805.rc151873374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31805#discussion_r151873567
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -0,0 +1,25 @@
> +# Mutable users tests.
> +
> +import ./make-test.nix ({ pkgs, ...} : {
> +  name = "mutable-users";

Good catch.

A more important question: do you think a separate test like this is useful?
