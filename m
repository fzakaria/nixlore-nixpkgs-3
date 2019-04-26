From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: 1.0.0 -> 1.1.4
Date: Fri, 26 Apr 2019 19:32:56 +0000
Message-ID: <60275.rc279077513@nixpkgs.nixlore.dev>
In-Reply-To: <60275.patch.7359c0a3a5a5@nixpkgs.nixlore.dev>
References: <60275@nixpkgs.nixlore.dev> <60275.patch.7359c0a3a5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60275#discussion_r279077513
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dragonfly-reverb/default.nix b/pkgs/applications/audio/dragonfly-reverb/default.nix
> @@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "michaelwillis";
>      repo = "dragonfly-reverb";
> -    rev = "1.0.0";
> -    sha256 = "05m4hd8lg0a7iiia6cbiw5qmc4p8vbkxp2qh7ywaabawiwa9r24x";
> +    rev = "1.1.4";

You can now use `pname = "dragonfly-reverb"` and `version = "1.1.4"`. Nix will automatically concatenate them.
Then you can do:
```suggestion
    rev = version;
```

and also `repo = pname`
