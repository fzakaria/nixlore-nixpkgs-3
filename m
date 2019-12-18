From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio equalizer "qpaeq" has missing run-time dependencies
Date: Wed, 18 Dec 2019 22:47:34 +0000
Message-ID: <8384.c567246939@nixpkgs.nixlore.dev>
In-Reply-To: <8384@nixpkgs.nixlore.dev>
References: <8384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8384#issuecomment-567246939
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is my shitty unfinished derivation that should work if someone wants to finish it

```
# qt5.callPackage

{ makeDerivation, python3 }:

makeDerivation {
  name = "qpaeq";
  buildInputs = [
    python3.withPackages (ppkgs: with ppkgs; [ pyqt5 sip dbus-python ]);
    # also include qt5 stuff?
  ];
  
  src = # pulseaudio
  
  buildPhase = "true";
  
  installPhase = ''
    install -D bin/qpaeq $out/bin/qpaeq
    '';
}
```
