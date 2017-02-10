From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Fri, 10 Feb 2017 02:35:43 +0000
Message-ID: <21991.c278841653@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278841653
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bingo! yubikey is doing strange manipulation of LD_LIBRARY_PATH and LD_PRELOAD.
We can see that pycard did not work properly before because eid-viewer also had to wrap itself with LD_LIBRARY_PATH.
In the case of eid-viewer this is a good news. for yubikey, more investigatiosn are needed.

```
$ ack LD_LIBRARY | grep pcsc
pkgs/development/tools/misc/gpshell/default.nix:17:    wrapProgram "$out/bin/gpshell" --prefix LD_LIBRARY_PATH : "${gppcscconnectionplugin}/lib"
pkgs/tools/security/eid-viewer/default.nix:22:    wrapProgram $out/bin/eid-viewer --suffix LD_LIBRARY_PATH : ${pcsclite}/lib
pkgs/applications/misc/yubioath-desktop/default.nix:21:    makeWrapperArgs = ''--prefix LD_LIBRARY_PATH : "${pcsclite}/lib:${yubikey-personalization}/lib" --prefix LD_PRELOAD : "${yubikey-personalization}/lib/libykpers-1.so"'';
```
