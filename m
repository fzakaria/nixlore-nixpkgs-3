From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: init at unstable-2018-03-15
Date: Thu, 27 Feb 2020 19:32:31 +0000
Message-ID: <81200.rc385325933@nixpkgs.nixlore.dev>
In-Reply-To: <81200.rc385319552@nixpkgs.nixlore.dev>
References: <81200@nixpkgs.nixlore.dev> <81200.rc385319552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81200#discussion_r385325933
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edid-generator/default.nix b/pkgs/tools/misc/edid-generator/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  postPatch = ''
> +    patchShebangs modeline2edid
> +  '';
> +
> +  configurePhase = (stdenv.lib.concatMapStringsSep "\n" (m: "echo \"${m}\" | ./modeline2edid -") modelines);
> +
> +  installPhase = ''
> +    install -Dm 444 *.bin -t "$out"

did that.
