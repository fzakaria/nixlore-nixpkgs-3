From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksmoothdock: init at 6.3 stable
Date: Thu, 28 May 2020 16:08:28 +0000
Message-ID: <88204.c635443491@nixpkgs.nixlore.dev>
In-Reply-To: <88204@nixpkgs.nixlore.dev>
References: <88204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88204#issuecomment-635443491
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit just seems to remove the derivation all together?

As for the previous commit that does have the derivation:
https://github.com/NixOS/nixpkgs/blob/ed9b1fb73c5759a2815258972e1965f15735a715/pkgs/desktops/plasma-5/ksmoothdock/default.nix#L31 should use `cmakeDir`, i think.

Also, the use of `lib` and `stdenv.lib` in meta is not consistent. Could just do 
```nix
  meta = with stdenv.lib; {
    description = "A cool desktop panel for KDE Plasma 5";
    license = licenses.mit;
    homepage = "https://dangvd.github.io/ksmoothdock/";
    maintainers = with maintainers; [ shamilton ];
    platforms = platforms.linux;
  };
```
and lose the `lib` attribute, a bit cleaner imo.

Also, shouldn't `extra-cmake-modules` be a `nativeBuildInput`?
