From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Sun, 05 Jul 2026 09:58:24 +0000
Message-ID: <513841.rc3524660888@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.d70e4119b533@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.d70e4119b533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3524660888
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705095824.TSmB7cuzAnprEu0tkS3il0hL3XT_M_53s5DKIL-BaIY@z>

> diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix

```suggestion
  # Disable symlink creation that tries to write to /usr/local/bin
  postPatch = ''
    sed -i 's/if(NOT WIN32 AND NOT CMAKE_INSTALL_PREFIX/if(FALSE AND NOT CMAKE_INSTALL_PREFIX/' CMakeLists.txt
  '';
```
Leave comments outside of Nix strings to avoid useless rebuilds when rephrasing them.
