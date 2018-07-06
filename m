From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-pw-mgr: init 2.3.2
Date: Fri, 06 Jul 2018 10:57:48 +0000
Message-ID: <43100.rc200619887@nixpkgs.nixlore.dev>
In-Reply-To: <43100.patch.e921aa02b198@nixpkgs.nixlore.dev>
References: <43100@nixpkgs.nixlore.dev> <43100.patch.e921aa02b198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43100#discussion_r200619887
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnu-pw-mgr/default.nix b/pkgs/tools/security/gnu-pw-mgr/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  buildInputs = [ gnulib ];
> +
> +  meta = with lib; {
> +    homepage = https://www.gnu.org/software/gnu-pw-mgr/;
> +    description = "A password manager designed to make it easy to reconstruct difficult passwords";
> +    license = with licenses; [ gpl3Plus lgpl3Plus ];
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = [ ];

To become a maintainer for this package, add yourself here like this:
`maintainers = with maintainers; [ qoelet ]; `
