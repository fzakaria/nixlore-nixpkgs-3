From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quasselcore doesn't work because qt5 libs don't have sqlite plugin enabled
Date: Wed, 20 Sep 2017 11:44:44 +0000
Message-ID: <28911.c330826805@nixpkgs.nixlore.dev>
In-Reply-To: <28911@nixpkgs.nixlore.dev>
References: <28911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28911#issuecomment-330826805
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DIzFer It means `environment.systemPackages = [ sddm ];` and `execCmd = "exec /run/current-system/sw/bin/sddm";` in the sddm example.

quasselcore also works as a service with this `preFixup` in `pkgs/applications/networking/irc/quassel/default.nix`:
```
preFixup = lib.optionalString buildCore ''
  wrapProgram "$out/bin/quasselcore" --suffix PATH : "${qtbase.bin}/bin"
''
```
