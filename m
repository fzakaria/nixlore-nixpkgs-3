From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brscan4 scanimage segfault
Date: Thu, 09 Apr 2020 20:02:21 +0000
Message-ID: <84819.c611726061@nixpkgs.nixlore.dev>
In-Reply-To: <84819@nixpkgs.nixlore.dev>
References: <84819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84819#issuecomment-611726061
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier I decided to fix the problem with brscan4 first.
Here's my solution:
```      # scanning fix
      nixpkgs.config.packageOverrides = pkgs: with pkgs; {
        sane-backends = sane-backends.overrideAttrs (oldAttrs: {
            nativeBuildInputs = oldAttrs.nativeBuildInputs or [] ++ [ makeWrapper ];
            postInstall = ''
              ${oldAttrs.postInstall or ""}

              mv $out/bin/scanimage $out/bin/scanimage.old
              makeWrapper $out/bin/scanimage.old $out/bin/scanimage \
                --prefix LD_LIBRARY_PATH ":" ${libusb1}/lib
            '';
          }
        );
      };

```
