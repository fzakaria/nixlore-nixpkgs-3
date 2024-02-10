From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabled Virtual Keyboard at login is stuck afterward
Date: Sat, 10 Feb 2024 21:40:40 +0000
Message-ID: <55423.c1937197177@nixpkgs.nixlore.dev>
In-Reply-To: <55423@nixpkgs.nixlore.dev>
References: <55423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55423#issuecomment-1937197177
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happens 2024 with sddm if I set a custom theme.

Edit:

To fix with newer versions of sddm settings I had to add this to configuration:
```nix
  services.xserver.displayManager.sddm.settings = {
    General = {
      InputMethod="";
     };
   };
```
