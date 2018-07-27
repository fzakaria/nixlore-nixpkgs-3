From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-shell: init at 0.0.21
Date: Fri, 27 Jul 2018 17:02:44 +0000
Message-ID: <43802.rc205838241@nixpkgs.nixlore.dev>
In-Reply-To: <43802.patch.423972a257a9@nixpkgs.nixlore.dev>
References: <43802@nixpkgs.nixlore.dev> <43802.patch.423972a257a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43802#discussion_r205838241
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-shell/default.nix b/pkgs/development/tools/kube-shell/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    sha256 = "0966szv0n6mpsxfphv8z4h1h1rikhx4k8z3v5p9b2vmmw8048rn5";
> +    rev = "v${version}";
> +    repo = "kube-shell";
> +    owner = "cloudnativelabs";
> +  };
> +
> +  buildInputs = with pythonPackages; [ pexpect ];

You will need to add to build inputs all of these:
```
    'prompt-toolkit>=1.0.10,<1.1.0',
    'Pygments>=2.1.3,<3.0.0',
    'fuzzyfinder>=1.0.0',
    'click>=4.0,<7.0',
'kubernetes>=0.10.0,<3.0.0',
```
