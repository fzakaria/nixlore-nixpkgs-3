From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-subrepo: init at 0.4.0
Date: Fri, 23 Aug 2019 21:56:50 +0000
Message-ID: <67217.rc317314676@nixpkgs.nixlore.dev>
In-Reply-To: <67217.rc316466058@nixpkgs.nixlore.dev>
References: <67217@nixpkgs.nixlore.dev> <67217.rc316466058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67217#discussion_r317314676
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-subrepo/default.nix b/pkgs/applications/version-management/git-and-tools/git-subrepo/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "ingydotnet";
> +    repo = "git-subrepo";
> +    rev = "${version}";
> +    sha256 = "05m2dm9gq2nggwnxxdyq2kjj584sn2lxk66pr1qhjxnk81awj9l7";
> +  };
> +
> +  buildInputs = [
> +    git which

Ah I see. Can you move `which` to `nativeBuildInputs` then?

Also, I guessing this hard depends on the git executables, can you wrap the program like?
```
nativeBuildInputs = [
  makeWrapper
];

postFixup = ''
  wrapProgram $out/bin/$program_name \
    --prefix PATH : "${git}/bin"
'';
