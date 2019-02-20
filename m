From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasht: init at v2.3.0
Date: Wed, 20 Feb 2019 19:48:35 +0000
Message-ID: <56099.rc258648570@nixpkgs.nixlore.dev>
In-Reply-To: <56099.rc258623232@nixpkgs.nixlore.dev>
References: <56099@nixpkgs.nixlore.dev> <56099.rc258623232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56099#discussion_r258648570
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dasht/default.nix b/pkgs/tools/misc/dasht/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "sunaku";
> +    repo   = "dasht";
> +    rev    = "v${version}";
> +    sha256 = "0d0pcjalba58nvxdgn39m4b6n9ifajf3ygyjaqgvzwxzgpzw0a60";
> +  };
> +
> +  propagatedBuildInputs = [

something like:
```nix
{
  deps = lib.makeBinPath (with pkgs; [ sqlite foo1 foo2 (placeholder "out") ]);
  postInstall = ''
    for i in $out/bin/*; do
      wrapProgram $i --prefix PATH : ${deps};
    done;
  '';
}
```
(untested)
