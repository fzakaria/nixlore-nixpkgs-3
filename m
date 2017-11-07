From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: init at 6.0
Date: Tue, 07 Nov 2017 20:51:08 +0000
Message-ID: <31374.rc149499622@nixpkgs.nixlore.dev>
In-Reply-To: <31374.patch.4ca7f468634b@nixpkgs.nixlore.dev>
References: <31374@nixpkgs.nixlore.dev> <31374.patch.4ca7f468634b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31374#discussion_r149499622
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas/default.nix b/pkgs/tools/security/doas/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  postPatch = ''
> +    sed -i '/\(chown\|chmod\)/d' bsd.prog.mk
> +  '';
> +
> +  buildInputs = [ bison ];
> +
> +  meta = with lib; {
> +    description = "Portable version of the OpenBSD doas command";

This is trivial, but the description only tells that doas is doas. Could you write a better one?
