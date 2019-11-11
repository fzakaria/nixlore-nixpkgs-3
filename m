From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libX11 dev-dependency in intel-media-driver causes runtime problems
Date: Mon, 11 Nov 2019 20:35:29 +0000
Message-ID: <73236.c552604259@nixpkgs.nixlore.dev>
In-Reply-To: <73236@nixpkgs.nixlore.dev>
References: <73236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73236#issuecomment-552604259
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically you use patchelf in this way:
```nix
{
  postFixup = ''
    patchelf --set-rpath "$(patchelf --print-rpath $out/.../some-ELF):${stdenv.lib.makeLibraryPath [ package1 package2 ]}" \
      $out/.../that-same-ELF
  '';
}
```
