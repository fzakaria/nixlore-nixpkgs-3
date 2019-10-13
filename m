From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Sun, 13 Oct 2019 11:41:45 +0000
Message-ID: <66830.rc334274634@nixpkgs.nixlore.dev>
In-Reply-To: <66830.patch.9e28a219fa04@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev> <66830.patch.9e28a219fa04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#discussion_r334274634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tclreadline/default.nix b/pkgs/development/interpreters/tclreadline/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  version = "2.3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "flightaware";
> +    repo = "tclreadline";
> +    rev = "v${version}";
> +    sha256 = "0ik2nr6c9icgmx98zn2vginc89l87xn2d9rmxqjgpqpyfmj14dc3";
> +  };

```suggestion
  };
  
  patches = [
    # do not run ./configure from ./autogen.sh
    (fetchpatch {
      url = "https://github.com/flightaware/tclreadline/commit/1be33100816577058cb01e74f1bd5abf4c5ae438.patch";
      sha256 = "1mh96sdcr0kz0j41pn2873j3xc9d7cbxnq8h1mywwxrqffvkj44v";
    })
  ];
```
