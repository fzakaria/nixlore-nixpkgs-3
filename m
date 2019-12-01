From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ffmpeg-python: init at 0.2.0
Date: Sun, 01 Dec 2019 07:50:59 +0000
Message-ID: <73194.rc352325999@nixpkgs.nixlore.dev>
In-Reply-To: <73194.rc344565379@nixpkgs.nixlore.dev>
References: <73194@nixpkgs.nixlore.dev> <73194.rc344565379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73194#discussion_r352325999
X-GitHub-Login: jonringer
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

does it shell out to the cli utility? Or does it link against a shared library, they have very different implications :)
