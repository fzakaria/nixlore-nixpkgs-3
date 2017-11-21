From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wimlib: init at 1.12.0
Date: Tue, 21 Nov 2017 20:46:35 +0000
Message-ID: <31898.rc152396445@nixpkgs.nixlore.dev>
In-Reply-To: <31898.rc152395440@nixpkgs.nixlore.dev>
References: <31898@nixpkgs.nixlore.dev> <31898.rc152395440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31898#discussion_r152396445
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/wimlib/default.nix b/pkgs/tools/archivers/wimlib/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      wrapProgram $prog --prefix PATH : ${path}
> +    done
> +  '';
> +
> +  doCheck = true;
> +
> +  preCheck = ''
> +    patchShebangs tests

some of the tests are supposed to execute `ntfs3g`. The tests are setup in a way that skips execution if the optional binaries are not available.
