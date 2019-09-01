From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: init at 4.8.5
Date: Sun, 01 Sep 2019 20:51:30 +0000
Message-ID: <67849.rc319774849@nixpkgs.nixlore.dev>
In-Reply-To: <67849.rc319771530@nixpkgs.nixlore.dev>
References: <67849@nixpkgs.nixlore.dev> <67849.rc319771530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67849#discussion_r319774849
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  buildPhase = '''';
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r lib/ jar/ $out/
> +    mkdir -p $out/bin
> +    # Keeping original location of 'filebot.sh' file relative to other files in the package due to assumptions in the script.
> +    cp filebot.sh $out/filebot.sh

Great idea! I'm onto it
