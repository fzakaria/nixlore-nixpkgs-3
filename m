From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 01:26:32 +0000
Message-ID: <65397.rc310850052@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.e39d7fab273e@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.e39d7fab273e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310850052
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/sympa/default.nix b/pkgs/servers/mail/sympa/default.nix
> @@ -0,0 +1,120 @@
> +{ stdenv, perlPackages, fetchFromGitHub, makeWrapper, autoreconfHook
> +, dataDir ? "/var/lib/sympa"

This doesn't seem necessary now that you hardcode `dataDir` in the module.
