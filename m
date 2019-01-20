From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pb cli and capture initialization
Date: Sun, 20 Jan 2019 17:44:07 +0000
Message-ID: <54349.rc249288730@nixpkgs.nixlore.dev>
In-Reply-To: <54349.rc249287257@nixpkgs.nixlore.dev>
References: <54349@nixpkgs.nixlore.dev> <54349.rc249287257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54349#discussion_r249288730
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/capture/default.nix b/pkgs/tools/misc/capture/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  wrapProgram $out/bin/capture \
> +    --prefix PATH : '${stdenv.lib.makeBinPath [ slop ffmpeg ]}'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A no bullshit screen capture tool";
> +    homepage = "https://github.com/buhman/capture";
> +    maintainers = [ maintainers.ar1a ];

I thought the GitHub TOS changed to grant some basic licenses, but it turns out to be much more minimal than I expected:

> If you publish your source code in a public repository on GitHub, according to the Terms of Service, other GitHub users have the right to view and fork your repository within the GitHub site.

I don't know ... I think there isn't a strict policy around requiring a license for Nixpkgs inclusion, but it sure seems there should be one ;)

I won't block on this problem.
