From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive-new: deps for minted
Date: Mon, 19 Oct 2015 13:24:16 +0000
Message-ID: <10478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10478
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minted is missing these deps:

``` nix
{
  deps."keyval2e" = tl."keyval2e";
  deps."fancyvrb" = tl."fancyvrb";
  deps."float" = tl."float";
  deps."ifthenx" = tl."ifthenx";
  deps."ifplatform" = tl."ifplatform";
  deps."etoolbox" = tl."etoolbox";
  deps."xstring" = tl."xstring";
  deps."xcolor" = tl."xcolor";
  deps."lineno" = tl."lineno";
  # deps."pdftexcmds" = tl."pdftexcmds";
  # deps."calc" = tl."calc";
  # deps."kvoptions" = tl."kvoptions";
}
```

The last three are listed in the [manual](file:///home/philip/Downloads/minted.pdf), but I couldn’t find them. It seems to work without them.

Is the pkgs file automatically generated from CTAN?

minted also requires external programs, `pygments`, `python` and `which`; how should these be handled?

cc @vcunat 
Thanks for the superb work!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10478
