From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybitmessage: 0.4.4 -> 0.6.2
Date: Mon, 17 Jul 2017 12:15:43 +0000
Message-ID: <26616.rc127691857@nixpkgs.nixlore.dev>
In-Reply-To: <26616.patch.b9a3a3b6a25b@nixpkgs.nixlore.dev>
References: <26616@nixpkgs.nixlore.dev> <26616.patch.b9a3a3b6a25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26616#discussion_r127691857
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix b/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix
> @@ -1,33 +1,29 @@
> [...]
>  
> -  postInstall = ''
> -    substituteInPlace $out/bin/pybitmessage \
> -      --replace "exec python2" "exec ${pythonPackages.python}/bin/python" \
> -      --replace "/opt/openssl-compat-bitcoin/lib/" "${openssl.out}/lib/"
> -    wrapProgram $out/bin/pybitmessage \
> -      --prefix PYTHONPATH : "$(toPythonPath $out):$PYTHONPATH"
> +  makeWrapperArgs = ''

Patching the source to hardcode paths to libraries has preference over setting `LD_LIBRARY_PATH`.
