From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: 0.60.6.1 -> 0.60.8
Date: Fri, 25 Oct 2019 15:52:48 +0000
Message-ID: <71242.rc339122622@nixpkgs.nixlore.dev>
In-Reply-To: <71242.patch.75cae583b28d@nixpkgs.nixlore.dev>
References: <71242@nixpkgs.nixlore.dev> <71242.patch.75cae583b28d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71242#discussion_r339122622
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
> @@ -50,6 +44,7 @@ stdenv.mkDerivation rec {
>    # both include those files.
>    postInstall = ''
>      cp ${devaMapsSource}/u-deva.{cmap,cset} $out/lib/aspell/
> +    patchShebangs $out/bin/aspell-import

It's a Perl script, so I guess `perl` should rather be in `buildInputs`

And with `perl` in build inputs, the shebang patching should be done automatically and you would'nt need this line
