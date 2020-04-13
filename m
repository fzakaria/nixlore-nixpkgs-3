From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet-electron: init at 2.0.0
Date: Mon, 13 Apr 2020 21:50:01 +0000
Message-ID: <84898.rc407741895@nixpkgs.nixlore.dev>
In-Reply-To: <84898.rc407740108@nixpkgs.nixlore.dev>
References: <84898@nixpkgs.nixlore.dev> <84898.rc407740108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84898#discussion_r407741895
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jitsi-meet-electron/default.nix b/pkgs/applications/networking/instant-messengers/jitsi-meet-electron/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    name = "${pname}-${version}";
> +    inherit src;
> +  };
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontPatchELF = true;

It indeed seems it's not needed. Removed in 91aa477ee776a7c5de7a28fcc2922d888d14c684
