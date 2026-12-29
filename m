From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: re-sign with stable identifier so macOS Accessibility persists across rebuilds
Date: Tue, 29 Dec 2026 04:41:40 +0000
Message-ID: <517790.c8174503557@nixpkgs.nixlore.dev>
In-Reply-To: <517790@nixpkgs.nixlore.dev>
References: <517790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517790#issuecomment-8174503557
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signing the app bundle instead of the binary seems to give me "Sealed Resources". Will report back if the permissions keep popping up or remain stable. Agreed, this is more onerous than previous in 27.3 (best I could do was 9 clicks, 10 if removing a prior install).

```nix
  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
    ${lib.getExe rcodesign} sign \
      --binary-identifier com.federicoterzi.espanso \
      $out/Applications/Espanso.app
  '';
```

```
$ nix-build
/nix/store/1mwzdcd3ianz9378l96inndph6ndq3z4-espanso-2.4.1
$ codesign -dvv ./result/Applications/Espanso.app/
Executable=/nix/store/1mwzdcd3ianz9378l96inndph6ndq3z4-espanso-2.4.1/Applications/Espanso.app/Contents/MacOS/espanso
Identifier=com.federicoterzi.espanso
Format=app bundle with Mach-O thin (arm64)
CodeDirectory v=20400 size=152146 flags=0x2(adhoc) hashes=4748+3 location=embedded
Signature=adhoc
Info.plist entries=17
TeamIdentifier=not set
Sealed Resources version=2 rules=13 files=1
Internal requirements count=0 size=12
Total signatures=1
Chosen signature=1
```
