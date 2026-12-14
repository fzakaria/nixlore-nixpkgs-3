From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intune-portal: latest version bump missing libfido2 dependency
Date: Mon, 14 Dec 2026 15:26:30 +0000
Message-ID: <602363.c7704131223@nixpkgs.nixlore.dev>
In-Reply-To: <602363@nixpkgs.nixlore.dev>
References: <602363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602363#issuecomment-7704131223
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround if folks need it:
```
 nixpkgs.overlays = [
      (final: prev: {
        intune-portal = prev.intune-portal.overrideAttrs (old: {
          postBuild = (old.postBuild or "") + ''
            for b in intune-portal intune-agent intune-daemon; do
              patchelf --add-rpath ${prev.lib.makeLibraryPath [ prev.libfido2 ]} opt/microsoft/intune/bin/$b
            done
          '';
        });
      })
    ];
```
