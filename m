From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tab: init at 7.1
Date: Tue, 03 Sep 2019 22:37:51 +0000
Message-ID: <67965.rc320506946@nixpkgs.nixlore.dev>
In-Reply-To: <67965.rc320096124@nixpkgs.nixlore.dev>
References: <67965@nixpkgs.nixlore.dev> <67965.rc320096124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67965#discussion_r320506946
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/tab/default.nix b/pkgs/tools/text/tab/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ python2 ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''make test'';
> +
> +  installPhase = ''

> Yes, 2 lines can be combined, what would be an advantage of that solution, besides saving one line :) ?

```install``` allows you to create the directory, copy files, set permissions and set ownership all in one go which makes it much easier to read in general (not just in the context of nix) as it keeps everything that touches a certain file or set of files together in one place as opposed to spread out.
