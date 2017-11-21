From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wimlib: init at 1.12.0
Date: Tue, 21 Nov 2017 20:42:10 +0000
Message-ID: <31898.rc152395440@nixpkgs.nixlore.dev>
In-Reply-To: <31898.patch.32ce4707207a@nixpkgs.nixlore.dev>
References: <31898@nixpkgs.nixlore.dev> <31898.patch.32ce4707207a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31898#discussion_r152395440
X-GitHub-Login: Mic92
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

Correct me if I am wrong, but the extra commands where not required to pass the test suite.
