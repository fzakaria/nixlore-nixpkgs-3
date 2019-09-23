From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osxsnarf: init at 0.1.0
Date: Mon, 23 Sep 2019 19:23:38 +0000
Message-ID: <69304.rc327287610@nixpkgs.nixlore.dev>
In-Reply-To: <69304.rc327215137@nixpkgs.nixlore.dev>
References: <69304@nixpkgs.nixlore.dev> <69304.rc327215137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69304#discussion_r327287610
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/osxsnarf/default.nix b/pkgs/os-specific/darwin/osxsnarf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = ''
> +    make prefix=$out install
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Plan 9-inspired way to share your OS X clipboard";
> +    homepage = https://github.com/eraserhd/osxsnarf;
> +    license = licenses.unlicense;

This was a very old piece of code I resurrected.   I talked to the original author, and "unlicense" was close enough to the original intent, because "we didn't worry about licenses too much those days."  (There's an official-looking `UNLICENSE` in the source repo.)
