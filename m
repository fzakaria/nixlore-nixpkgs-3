From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-linkedin: init at 26.11
Date: Fri, 18 Dec 2026 21:52:43 +0000
Message-ID: <603359.rc4983734511@nixpkgs.nixlore.dev>
In-Reply-To: <603359.patch.e0275c137654@nixpkgs.nixlore.dev>
References: <603359@nixpkgs.nixlore.dev> <603359.patch.e0275c137654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603359#discussion_r4983734511
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218215243.ST6_mKHfLYIrJP8PBoOE85vAUfS8gcY0mdETQ5K-Wa4@z>

> diff --git a/pkgs/by-name/ma/mautrix-linkedin/package.nix b/pkgs/by-name/ma/mautrix-linkedin/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # will become the default at the next release, other bridges already use it
> +  tags = [ "goolm" ];
> +
> +  doCheck = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {

should use `versionCheckHook` in `installCheckPhase` instead, see https://ryantm.github.io/nixpkgs/hooks/versionCheckHook/#versioncheckhook
