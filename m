From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ISPC devel leads to failed build
Date: Sun, 01 Oct 2017 09:42:28 +0000
Message-ID: <29979.c333365246@nixpkgs.nixlore.dev>
In-Reply-To: <29979@nixpkgs.nixlore.dev>
References: <29979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29979#issuecomment-333365246
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I'm wrong, I also had to override the llvm version:

This is my custom ispc rule:

```
ispc = (pkgs.ispc.overrideAttrs (oldAttrs: rec
  {
      version = "1.9.1";
      rev = "v1.9.1";

       src = pkgs.fetchFromGitHub {
        owner = "ispc";
        repo = "ispc";
        rev = "v1.9.1";
        sha256 = "1wwsyvn44hd5iyi5779l5378x096307slpyl29wrsmfp66796693";
      };
  })).override
  {
    llvmPackages = pkgs.llvmPackages_39;
  };
```

Which is roughly the opposite of the last `ispc` commit. However it works, so I don't understand the motivation behind the LLVM requirement bump and the use of a devel version for ispc.
