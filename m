From: "ldelelis" <ldelelis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyfcm: init at 1.4.7
Date: Sun, 25 Aug 2019 16:53:07 +0000
Message-ID: <67321.rc317406508@nixpkgs.nixlore.dev>
In-Reply-To: <67321.rc316999108@nixpkgs.nixlore.dev>
References: <67321@nixpkgs.nixlore.dev> <67321.rc316999108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67321#discussion_r317406508
X-GitHub-Login: ldelelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfcm/default.nix b/pkgs/development/python-modules/pyfcm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "cce6c999d8ffe39a44c42329f40c73306586102c6379fc726ea217070b72b967";
> +  };
> +
> +  propagatedBuildInputs = [ requests-toolbelt ];
> +
> +  # Pypi does not provide test files
> +  doCheck = false;

@jonringer Testing implies communication with an external API (Google's FCM), using a valid API key. Is this basis to disable testing altogether or should I look for a way to disable those tests?
