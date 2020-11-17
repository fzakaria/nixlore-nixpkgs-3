From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Tue, 17 Nov 2020 02:52:11 +0000
Message-ID: <64319.rc524851434@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc524437423@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc524437423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524851434
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    cp -r share/cling $out/share
> +  '';
> +
> +  baseCling = if standalone then clingStandalone else clingFull;
> +
> +in
> +
> +if isolate then

Okay, I exported `cling` and `clingUnwrapped`. I was unsure about how to export `cling.unwrapped`--set an attribute on the existing derivation? Please let me know if I should change it.
