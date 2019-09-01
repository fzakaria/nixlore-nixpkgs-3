From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: init at 4.8.5
Date: Sun, 01 Sep 2019 19:08:14 +0000
Message-ID: <67849.rc319771530@nixpkgs.nixlore.dev>
In-Reply-To: <67849.patch.67cbdaed40cf@nixpkgs.nixlore.dev>
References: <67849@nixpkgs.nixlore.dev> <67849.patch.67cbdaed40cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67849#discussion_r319771530
X-GitHub-Login: symphorien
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

To somewhat respect the FHS in $out, you could put everything in `$out/opt` and then link `$out/bin/filebot.sh` to `$out/opt/filebot.sh`.
