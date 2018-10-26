From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Fri, 26 Oct 2018 18:43:36 +0000
Message-ID: <49080.rc228629517@nixpkgs.nixlore.dev>
In-Reply-To: <49080.patch.6ba1fcf9701d@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev> <49080.patch.6ba1fcf9701d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#discussion_r228629517
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hybridreverb2/default.nix b/pkgs/applications/audio/hybridreverb2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  impulseDB = fetchzip {
> +    url = "https://github.com/${owner}/${pname}-${DBname}/archive/v${DBversion}.zip";
> +    sha256 = "1dha2kra50i86wvwbx7k1wgr2ws742583y1cnk2p8h58cdi4ynsl";
> +  };
> +
> +  src = fetchFromGitHub {
> +    owner = owner;

if you prefer, you can write `inherit owner;`
