From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl.sh: init at 2.9.5-1
Date: Sat, 23 Sep 2017 12:16:20 +0000
Message-ID: <29694.rc140632300@nixpkgs.nixlore.dev>
In-Reply-To: <29694.patch.02d9d40d99d5@nixpkgs.nixlore.dev>
References: <29694@nixpkgs.nixlore.dev> <29694.patch.02d9d40d99d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29694#discussion_r140632300
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/testssl/default.nix b/pkgs/applications/networking/testssl/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    # Make wrapper to let the script know where the etc folder is
> +    wrapProgram $out/bin/testssl.sh                                            \
> +      --set TESTSSL_INSTALL_DIR $out                                           \
> +      --set PATH '${lib.makeBinPath (with pkgs; [ openssl ])}:$PATH'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "testssl.sh is a commandline tool to check a server's TLS/SSL capabilities";

Please drop the `"foo is a ..."` from the short description.
