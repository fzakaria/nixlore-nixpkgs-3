From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move stdenvCross and customStdenv to pkgs/stdenv
Date: Sat, 05 Nov 2016 20:51:55 +0000
Message-ID: <20108.rc86673050@nixpkgs.nixlore.dev>
In-Reply-To: <20108.rc86668025@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev> <20108.rc86668025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108#discussion_r86673050
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    config = builtins.removeAttrs config [ "replaceStdenv" ];
> +  };
> +  vanillaStdenv = (import ../. (args // argClobber // {
> +    allPackages = args: allPackages (argClobber // args);
> +  })).stdenv;
> +
> +  # Yeah this isn't so cleanly just build-time packages yet. Notice the the
> +  # buildPackages <-> stdenvCross cycle. Yup, it's very weird.

both, the "the the", and explaining why this works.
