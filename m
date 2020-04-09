From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Host lookup fails when using wins nss plugin.
Date: Thu, 09 Apr 2020 21:20:32 +0000
Message-ID: <43607.c611758263@nixpkgs.nixlore.dev>
In-Reply-To: <43607@nixpkgs.nixlore.dev>
References: <43607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43607#issuecomment-611758263
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround (but ugly):
```nix
{
  environment.etc."ld-nix.so.preload".text = ''
    ${pkgs.samba4Full}/lib/libnss_winbind.so.2
  '';
}
```

cc @arianvp @Mic92 @FRidh
