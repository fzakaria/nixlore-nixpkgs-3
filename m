From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Thu, 29 Mar 2018 09:56:02 +0000
Message-ID: <38028.rc178007806@nixpkgs.nixlore.dev>
In-Reply-To: <38028.patch.545495b13288@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev> <38028.patch.545495b13288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#discussion_r178007806
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/frescobaldi/default.nix b/pkgs/misc/frescobaldi/default.nix
> @@ -1,19 +1,20 @@
> [...]
> +    sha256 = "1yn18pwsjxpxz5j3yfysmaif8k0vqahj5c7ays9cxsylpg9hl7jd";
>    };
>  
> -  propagatedBuildInputs = with pythonPackages; [ lilypond
> -    pyqt4 poppler-qt4 pygame ];
> +  propagatedBuildInputs = [ lilypond pygame python-ly poppler-qt5 ];
>  
> -  patches = [ ./setup.cfg.patch ./python-path.patch ];

if these patches aren't used anymore, they should be removed as well...
