From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: value is a function while a list was expected, at /nix/store/7wp1q60z6ha9wv8w0dfgr8ad2j9232ni-nixos-18.09.1834.9d608a6f592/nixos/pkgs/top-level/stage.nix:189:8
Date: Fri, 04 Jan 2019 18:53:42 +0000
Message-ID: <53413.c451534336@nixpkgs.nixlore.dev>
In-Reply-To: <53413@nixpkgs.nixlore.dev>
References: <53413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53413#issuecomment-451534336
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was caused by this in my ~/.config/nix/overlays.nix

```
self: super:

{
  haskellPackages = super.haskellPackages.override {
    overrides = hsSelf: hsSuper: {
      greenclip  = self.haskell.lib.overrideCabal hsSuper.greenclip  (oa: {
        version = "3.2.0";
        sha256 = "09ygvyrczxqsp2plwmwx021wmbq2vln9i4b5iaj0j26j7prykikq";
        executablePkgconfigDepends = oa.executablePkgconfigDepends ++ [super.xorg.libXdmcp];
      });

      wordexp  = self.haskell.lib.overrideCabal hsSuper.wordexp  (oa: {
        version = "0.2.2";
        sha256 = "1mbcrq89jz0dcibw66w0jdy4f4bfpx4zwjfs98rm3jjgdikwdzb4";
      });
    };
  };
}

```

I added that file to work around another issue. So possibly this could be closed?
