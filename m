From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fly: init at 5.3.0
Date: Sat, 13 Jul 2019 19:53:16 +0000
Message-ID: <64714.rc303216936@nixpkgs.nixlore.dev>
In-Reply-To: <64714.rc303214598@nixpkgs.nixlore.dev>
References: <64714@nixpkgs.nixlore.dev> <64714.rc303214598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64714#discussion_r303216936
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/fly/default.nix b/pkgs/development/tools/continuous-integration/fly/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A command line interface to Concourse CI";
> +    homepage = https://concourse-ci.org;
> +    license = "Apache-2.0";
> +    maintainers = with maintainers; [ ivanbrennan ];
> +    platforms = platforms.linux ++ platforms.darwin;

That's typical for the platforms. However, unless you really want to avoid this package on other platforms (such as Windows), I would leave this completely out. `buildGoModule` defaults it to `platforms.all`: https://github.com/NixOS/nixpkgs/blob/1ad69896552d88afc6f41cc7f0ddc392d8fff5fd/pkgs/development/go-modules/generic/default.nix#L196
