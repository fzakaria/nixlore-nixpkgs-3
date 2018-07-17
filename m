From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Tue, 17 Jul 2018 11:28:03 +0000
Message-ID: <42679.rc202985641@nixpkgs.nixlore.dev>
In-Reply-To: <42679.patch.6878c20af9d5@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev> <42679.patch.6878c20af9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#discussion_r202985641
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  version = "0.6.2b";
> +
> +  src = fetchFromGitHub {
> +    owner = "VCVRack";
> +    repo = "Rack";
> +    rev = "v${version}";
> +    sha256 = "0mn33aiafvqvds4hf9hywsr6f6y8y25g9vnjksf3cavxvnszy47y";
> +  };

You can just add `fetchSubodules = true;` here instead of fetching each dependency manually. Will also make it work for future updates. (Note that the hash will have to change).
