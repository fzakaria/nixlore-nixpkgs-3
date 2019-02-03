From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] all-packages.nix: move defaults to package files
Date: Sun, 03 Feb 2019 16:42:06 +0000
Message-ID: <55129.rc253309471@nixpkgs.nixlore.dev>
In-Reply-To: <55129.rc253308091@nixpkgs.nixlore.dev>
References: <55129@nixpkgs.nixlore.dev> <55129.rc253308091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55129#discussion_r253309471
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsvnssh/default.nix b/pkgs/build-support/fetchsvnssh/default.nix
> @@ -1,4 +1,4 @@
> -{stdenvNoCC, subversion, sshSupport ? false, openssh ? null, expect}: 
> +{stdenvNoCC, subversion, sshSupport ? true, openssh ? null, expect}:

I was only asking about default argument values, I agree with both your implied claims (ignoring the argument if the support if off is good, but fixing this is out of scope).

I think if it is called in Nixpkgs exactly once, it is acceptable to assume this is the only type of `callPackage` that will be applied.
