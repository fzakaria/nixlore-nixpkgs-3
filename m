From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ffmpeg-python: init at 0.2.0
Date: Sat, 30 Nov 2019 18:30:56 +0000
Message-ID: <73194.rc352298086@nixpkgs.nixlore.dev>
In-Reply-To: <73194.rc344565379@nixpkgs.nixlore.dev>
References: <73194@nixpkgs.nixlore.dev> <73194.rc344565379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73194#discussion_r352298086
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-python/default.nix b/pkgs/development/python-modules/ffmpeg-python/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ future ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python bindings for FFmpeg - with complex filtering support";

Well yes, if you mean it should provide `ffmpeg` as a runtime dependency. I did a force push to add `ffmpeg` to `propagatedUserEnvPkgs`. This should fix it up. Thank you for having a look.
