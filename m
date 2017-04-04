From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivation inputs determined by another derivation? (metaprogramming question)
Date: Tue, 04 Apr 2017 04:03:36 +0000
Message-ID: <24590.c291387616@nixpkgs.nixlore.dev>
In-Reply-To: <24590@nixpkgs.nixlore.dev>
References: <24590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24590#issuecomment-291387616
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info guys. Let me just check if I understand correctly before closing this issue.

> There is a feature that does just that, named "import from derivation": you can do import "${foo}/bar.nix"

Neat. So in my example I could have a first derivation (`d1`) that downloads the `foo.yaml` file and transforms it into a nix expression listing some sources, then a second derivation (`d2`) that loads this from the output of the first?

```nix
let d1 = mkDerivation { src = fetchurl "http://foo.com/foo.yaml"; ... };
    d2 = mkDerivation { src = import "${d1}/inputs.nix"; ... }; in
```

and this would be perfectly valid nix code and nothing to be ashamed about? :-)
