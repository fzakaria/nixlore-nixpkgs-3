From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriptcommunicator: init at 05.10
Date: Sun, 28 Apr 2019 19:27:48 +0000
Message-ID: <36747.rc279208669@nixpkgs.nixlore.dev>
In-Reply-To: <36747.rc279207762@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev> <36747.rc279207762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747#discussion_r279208669
X-GitHub-Login: JohnAZoidberg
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

Yeah, I noticed - it's rough...
Sure, I'd be happy if you can confirm that the main functionality works.
I'd change the commend to something like `# Cheetah and its wrapper are proprietary libraries and need special hardware`
