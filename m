From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet complain about pinetry not installed when trying to open it
Date: Wed, 20 Nov 2019 09:09:59 +0000
Message-ID: <73332.c555910998@nixpkgs.nixlore.dev>
In-Reply-To: <73332@nixpkgs.nixlore.dev>
References: <73332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-555910998
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juselius this didn't work for me. I still receive `gpg: decryption failed: No secret key`

Here's my declaration in `home.nix`:
```
    gpg-agent = { 
      enable = true; 
      defaultCacheTtl = 60480000; 
      defaultCacheTtlSsh = 60480000; 
      maxCacheTtl = 60480000; 
      maxCacheTtlSsh = 60480000; 
      enableSshSupport = true; 
      extraConfig = ''
        pinentry-program ${pkgs.pinentry-gtk2}/bin/pinentry;
        allow-emacs-pinentry
        allow-loopback-pinentry 
        ''; 
      }; 
```
