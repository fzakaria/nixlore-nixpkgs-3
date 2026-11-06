From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 06 Nov 2026 12:29:17 +0000
Message-ID: <579760.rc4492409086@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4492409086
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106122917.zqq2hqrZn-iPB7TVyPdmYVqwPxrProrOPpcjhLsDtcE@z>

> diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
> @@ -102,7 +182,456 @@ let
> [...]
> +        {
> +          name = "scenario-derived-user-too-long-errors";
> +          v =
> +            (builtins.tryEval
> +              (supportedEval { testServices."aaaaaaaaaaaaaaaaaaaaaaaaaaaa" = { }; })
> +              .config.testServices."aaaaaaaaaaaaaaaaaaaaaaaaaaaa".identity.user
> +            ).success == false;
> +        }

@roberth Do you want me to remove these tests? As removing `builtins.tryEval` here causes the test to fail, or is `builtins.tryEval` okay here?
