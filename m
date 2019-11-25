From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipscan: init at 3.6.2
Date: Mon, 25 Nov 2019 22:33:26 +0000
Message-ID: <74209.rc350458331@nixpkgs.nixlore.dev>
In-Reply-To: <74209.patch.5be34790f5f9@nixpkgs.nixlore.dev>
References: <74209@nixpkgs.nixlore.dev> <74209.patch.5be34790f5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74209#discussion_r350458331
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ipscan/default.nix b/pkgs/tools/security/ipscan/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  jar = fetchurl {
> +    url = "https://github.com/angryip/ipscan/releases/download/${version}/ipscan-linux64-${version}.jar";
> +    sha256 = "0fmrrxanw46g53jvlb50516jqwqjzky564bf3df9i3ymjffrfnw4";
> +  };
> +
> +  jarName = "${pname}-${version}.jar";
> +  jarPath = "$out/share/java/${jarName}";

please inline these into the `installPhase`, you're not using them elsewhere.
