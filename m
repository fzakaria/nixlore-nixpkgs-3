From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Tue, 27 Sep 2016 15:46:30 +0000
Message-ID: <18792.rc80725442@nixpkgs.nixlore.dev>
In-Reply-To: <18792@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r80725442
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/parse_version.nix b/pkgs/development/interpreters/ruby/parse_version.nix
> @@ -0,0 +1,91 @@
> [...]
> +  assert test_210.gitTag == "v2_1_10";
> +
> +  assert test_240.newVersioning == true;
> +  assert test_240.postfix == "preview4";
> +  assert test_240.patch == null;
> +  assert test_240.gitTag == "v2_4_0_preview4";
> +
> +  parseVersion

Running tests every time this file is used seems very wasteful.
