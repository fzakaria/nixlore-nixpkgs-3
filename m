From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriptcommunicator: init at 05.10
Date: Sun, 28 Apr 2019 19:17:35 +0000
Message-ID: <36747.rc279208325@nixpkgs.nixlore.dev>
In-Reply-To: <36747.rc279207762@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev> <36747.rc279207762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747#discussion_r279208325
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/scriptcommunicator/default.nix b/pkgs/tools/misc/scriptcommunicator/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/scriptcommunicator,lib}
> +
> +    # Need to fix this - i don't populate with it for now.
> +    #cp aardvarkI2cSpi/aardvark.so cheetahSpi/cheetah.so $out/lib/
> +    cp -a ScriptEditor/apiFiles exampleScripts images templates test $out/share/scriptcommunicator

anyway if we would test really , we need special hardware, plus i think cheetahspi is closed source and globally, this scriptcommunicator is not written by a developer using linux so things are a bit ugly on the build system. If people need it, he has to write some PR. i find this tool very interesting in the feature (qt script, qt ui and so) and i think 99% of possible user on nixos would use it for simple serial that i test. So no really harmful.
