From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriptcommunicator: init at 05.10
Date: Sun, 28 Apr 2019 19:00:48 +0000
Message-ID: <36747.rc279207752@nixpkgs.nixlore.dev>
In-Reply-To: <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev> <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747#discussion_r279207752
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/scriptcommunicator/default.nix b/pkgs/tools/misc/scriptcommunicator/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +, makeWrapper, makeDesktopItem
> +}:
> +
> +let
> +  pname = "scriptcommunicator";
> +  version = "05.10";
> +
> +  desktopItem = makeDesktopItem {

Nice! Good job, thinking about that.
I think `desktopName` should be `ScriptCommunicator`,
`GenericName` should be something like "Serial Terminal" or "Data Terminal" (I like the former better),
you can set `name = pname;`
I think exec should be the absolute path but I'm not sure if `$out/bin/ScriptCommunicator` works here.
