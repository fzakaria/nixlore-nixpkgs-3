From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriptcommunicator: init at 05.10
Date: Sun, 28 Apr 2019 18:47:15 +0000
Message-ID: <36747.rc279207214@nixpkgs.nixlore.dev>
In-Reply-To: <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev> <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747#discussion_r279207214
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/scriptcommunicator/default.nix b/pkgs/tools/misc/scriptcommunicator/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    #cp aardvarkI2cSpi/aardvark.so cheetahSpi/cheetah.so $out/lib/
> +    cp -a ScriptEditor/apiFiles exampleScripts images templates test $out/share/scriptcommunicator
> +    cp ScriptEditor/ScriptEditor $out/share/scriptcommunicator/
> +    cp DeleteFolder/DeleteFolder/DeleteFolder $out/share/scriptcommunicator/
> +    cp ScriptCommunicator $out/share/scriptcommunicator/
> +    cp documentation/Manual_ScriptCommunicator.pdf $out/share/scriptcommunicator/
> +    
> +    makeWrapper $out/share/scriptcommunicator/ScriptCommunicator $out/bin/scriptcommunicator \

Why not copy directly to `$out/bin` and wrap with `wrapProgram $out/bin/Scriptcommunicator --[args]`?
