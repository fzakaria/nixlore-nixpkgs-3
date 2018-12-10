From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Mon, 10 Dec 2018 02:00:56 +0000
Message-ID: <51731.rc240068111@nixpkgs.nixlore.dev>
In-Reply-To: <51731.rc240031371@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.rc240031371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240068111
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-selenium2library/default.nix b/pkgs/development/python-modules/robotframework-selenium2library/default.nix
> @@ -1,29 +1,22 @@
> [...]
> +  # Neither the PyPI tarball nor the repository has tests
> +  doCheck = false;
>  
> -  propagatedBuildInputs = [ robotframework selenium docutils decorator ];
> +  propagatedBuildInputs = [ robotframework-seleniumlibrary ];
>  
>    meta = with stdenv.lib; {
>      description = "Web testing library for Robot Framework";

I'm not sure, I think adding a to the project homepage should be enough; but if you prefer it I can add it to `longDescription`
