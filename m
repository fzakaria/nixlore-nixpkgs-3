From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip-desktop: init at 4.0.0
Date: Sun, 23 Feb 2020 17:25:25 +0000
Message-ID: <69423.rc383022825@nixpkgs.nixlore.dev>
In-Reply-To: <69423.patch.80641ef859e9@nixpkgs.nixlore.dev>
References: <69423@nixpkgs.nixlore.dev> <69423.patch.80641ef859e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69423#discussion_r383022825
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zulip-desktop/default.nix b/pkgs/applications/networking/instant-messengers/zulip-desktop/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  pname = "zulip-desktop";
> +  imageName = "Zulip";
> +  version = "4.0.0";
> +  executablename = "${imageName}-${version}${plat}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/zulip/${pname}/releases/download/v${version}/${executablename}.${archive_fmt}";

Have you tried building it from source? Seems like an electron app to me. See:

- https://github.com/zulip/zulip-desktop/blob/v4.0.0/development.md
- https://github.com/zulip/zulip-desktop/blob/v4.0.0/package.json#L23
