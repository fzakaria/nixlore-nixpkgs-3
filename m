From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriptcommunicator: init at 05.10
Date: Sat, 27 Apr 2019 00:16:56 +0000
Message-ID: <36747.rc279134729@nixpkgs.nixlore.dev>
In-Reply-To: <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev> <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747#discussion_r279134729
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/scriptcommunicator/default.nix b/pkgs/tools/misc/scriptcommunicator/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Scriptable data terminal which supports several interfaces";
> +    longDescription =
> +    "In addition to the simple sending and receiving of data ScriptCommunicator

Please do multiline strings like this:
```
longDescription = ''
  Foo
'';
```
