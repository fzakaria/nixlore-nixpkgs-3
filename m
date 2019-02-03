From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] all-packages.nix: move defaults to package files
Date: Sun, 03 Feb 2019 16:38:19 +0000
Message-ID: <55129.rc253309290@nixpkgs.nixlore.dev>
In-Reply-To: <55129.rc253308091@nixpkgs.nixlore.dev>
References: <55129@nixpkgs.nixlore.dev> <55129.rc253308091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55129#discussion_r253309290
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsvnssh/default.nix b/pkgs/build-support/fetchsvnssh/default.nix
> @@ -1,4 +1,4 @@
> -{stdenvNoCC, subversion, sshSupport ? false, openssh ? null, expect}: 
> +{stdenvNoCC, subversion, sshSupport ? true, openssh ? null, expect}:

Strictly speaking, the default it will get depends on `callPackage` implementation used, so the above should be okay, normally. In this instance, however, the output will depend on `openssh` anyway because the path gets burned into derivation irrespective of `sshSupport`. I'm not sure if fixing this should be in scope of this PR, though.
