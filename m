From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshguard + service: init at 2.0.0
Date: Fri, 10 Mar 2017 13:46:17 +0000
Message-ID: <23697.rc105398639@nixpkgs.nixlore.dev>
In-Reply-To: <23697.patch.20a5b5beadef@nixpkgs.nixlore.dev>
References: <23697@nixpkgs.nixlore.dev> <23697.patch.20a5b5beadef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23697#discussion_r105398639
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sshguard/default.nix b/pkgs/tools/security/sshguard/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "1.7.1";
> +  name = "sshguard-${version}";
> +
> +  src = fetchgit {
> +    url = "https://bitbucket.org/sshguard/sshguard.git";
> +    rev = "8600fd5b70cd80fad87c414fd7c410082991a209";
> +    sha256 = "1i2ic8nca4f61pl2ggjp4x4an37hhvjgk2wv4smjsj6lvz3bw06a";
> +  };

Why using `fetchgit` when you can get the stable release source from their SourceForge repo using `fetchurl` ?
https://sourceforge.net/projects/sshguard/files/sshguard/
