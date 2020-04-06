From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: additional dictionaries for wps-office
Date: Mon, 06 Apr 2020 05:20:44 +0000
Message-ID: <84327.c609571058@nixpkgs.nixlore.dev>
In-Reply-To: <84327@nixpkgs.nixlore.dev>
References: <84327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84327#issuecomment-609571058
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add something like this in a file under ~/.config/nixpkgs/overlays to archieve this:
```nix
self: super: {
    wpsoffice = let dict = builtins.fetchurl { url = "<url/of/zip/file>"; sha256 = "..."; };
    in super.wpsoffice.overrideAttrs (attrs: {
        installPhase = attrs.installPhase + ''
           ${super.unzip}/bin/unzip ${dict} -d $out/opt/kingsoft/wps-office/office6/dicts/spellcheck
        '';
    });
}
```
Check the build result, there may be something wrong in the command args but you got the idea.
I almost give up maintaining the wpsoffice package because I do not have enough skill to solve problems listed in this PR and recently tend to use Google Doc or Office inside a VM: https://github.com/NixOS/nixpkgs/pull/82408
