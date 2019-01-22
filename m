From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.overcommit: init at 0.46.0
Date: Tue, 22 Jan 2019 14:45:55 +0000
Message-ID: <54263.rc249808377@nixpkgs.nixlore.dev>
In-Reply-To: <54263.rc249281630@nixpkgs.nixlore.dev>
References: <54263@nixpkgs.nixlore.dev> <54263.rc249281630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54263#discussion_r249808377
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/overcommit/default.nix b/pkgs/applications/version-management/git-and-tools/overcommit/default.nix
> @@ -0,0 +1,15 @@
> +{ lib, bundlerEnv, ruby }:
> +
> +bundlerEnv {

With a `bundlerApp` the provided hooks won't work because ruby needs to find the overcommit library.
