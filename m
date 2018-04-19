From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Thu, 19 Apr 2018 12:26:46 +0000
Message-ID: <20649.c382714739@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-382714739
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To have ImageMagick.jl working,the function `preinit_libversion(lib, handle)` must be replaced with something like

```julia
function preinit_libversion(lib, handle)
    return VersionNumber(6, 0, 5)
end
```
