From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabled Virtual Keyboard at login is stuck afterward
Date: Thu, 28 Mar 2019 09:29:09 +0000
Message-ID: <55423.c477517075@nixpkgs.nixlore.dev>
In-Reply-To: <55423@nixpkgs.nixlore.dev>
References: <55423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55423#issuecomment-477517075
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I know that problem. My workaround is the following:
```nix
  services.xserver.displayManager.sddm.extraConfig = ''
    [General]
    InputMethod=
  '';
```

The manpage (`sddm.conf (5)`) tells the following about this option:
```
InputMethod=
    Set the Qt input method for the greeter. Tablet users with Qt Virtual Keyboard installed can set this to "qtvirtualkeyboard" for the on-screen keyboard. Other known values are "ibus" for the Intelligent Input Bus, or "compose" for dead keys support. Leave this empty if unsure. 
```
