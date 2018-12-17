From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easystroke: init at unstable-2016-07-05
Date: Mon, 17 Dec 2018 18:40:25 +0000
Message-ID: <52424.rc242267542@nixpkgs.nixlore.dev>
In-Reply-To: <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
References: <52424@nixpkgs.nixlore.dev> <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52424#discussion_r242267542
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    # Upstream development has ceased and some patches are now required to fix the build and avoid crashes:
> +    # https://web.archive.org/web/20181217031130/https://github.com/thjaeger/easystroke/wiki/BuildInstructions#Releases
> +    #
> +    # See also https://github.com/thjaeger/easystroke/pull/10#issuecomment-444132355
> +
> +    (fetchpatch {
> +      # Fix build failure with libsignc++ version 2.5.1 or newer
> +      url = "https://github.com/thjaeger/easystroke/pull/9/commits/22b28d25bb696e37e73b4bc641439b3db9f564ed.patch";

Please change the URL to https://github.com/thjaeger/easystroke/commit/22b28d25bb696e37e73b4bc641439b3db9f564ed.patch in case the PR gets rebased and the ref dropped (not certain if this can happen).
