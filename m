From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python modules/robotframework sshlibrary
Date: Fri, 14 Jun 2019 01:41:59 +0000
Message-ID: <62943.rc293634741@nixpkgs.nixlore.dev>
In-Reply-To: <62943.patch.ce0197fafcd3@nixpkgs.nixlore.dev>
References: <62943@nixpkgs.nixlore.dev> <62943.patch.ce0197fafcd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62943#discussion_r293634741
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-sshlibrary/default.nix b/pkgs/development/python-modules/robotframework-sshlibrary/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "fc5b5db63cf63a937bd4ada1a8b7508ec8a75d9454fa75e6410cbe72fd718de9";
> +  };
> +
> +  # buildInputs = [ unittest2 ];
> +  propagatedBuildInputs = [ robotframework paramiko scp ];

```suggestion
  # unit tests are impure
  doCheck = false;
  
  propagatedBuildInputs = [ robotframework paramiko scp ];
```
