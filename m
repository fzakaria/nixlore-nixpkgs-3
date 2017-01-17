From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please include `vi` in minimal install image.
Date: Tue, 17 Jan 2017 22:08:24 +0000
Message-ID: <20013.c273315944@nixpkgs.nixlore.dev>
In-Reply-To: <20013@nixpkgs.nixlore.dev>
References: <20013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20013#issuecomment-273315944
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I today downloaded the minimal iso image and it contained vim actually. Was it recently added? 
Otherwise using the following expression: 

```
vimMinimal = (vimUtils.makeCustomizable (callPackage ../applications/editors/vim/configurable.nix {
  inherit (darwin.apple_sdk.frameworks) CoreServices Cocoa Foundation CoreData;
  inherit (darwin) libobjc cf-private;
  lua = pkgs.lua5_1;
  config.vim = {
    lua = false;
    python = false;
    ruby = false;
  };

  features = "small"; # one of  tiny, small, normal, big or huge
  gui = "no";
})).merge {
  postFixup = ''
    rm -r $out/share $out/bin/vimtutor
  '';
};
```

I get a variant of vim which is only about 630Kb big (without squashfs compression), which is less then loading this issue page on github.
