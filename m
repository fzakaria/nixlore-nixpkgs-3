From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solaar: permissions error
Date: Thu, 12 Sep 2019 19:17:37 +0000
Message-ID: <52651.c530967145@nixpkgs.nixlore.dev>
In-Reply-To: <52651@nixpkgs.nixlore.dev>
References: <52651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52651#issuecomment-530967145
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see, didn't knew that wasn't on the stable branch.

In that case you could create your own udev rules derivation.

```
{ stdenv, solaar }:

stdenv.mkDerivation {
  pname = "logitech-udev-rules";
  inherit (solaar) version;

  buildCommand = ''
    install -Dm644 -t $out/etc/udev/rules.d ${solaar.src}/rules.d/*.rules
  '';
}
```
*Taken from nightly branch*

And include that in `services.udev.packages`. I'm not entirely sure if that's available on 19.03 though, on mobile atm.

Or you download that rules file and include it manually like I did before the rules package was a thing [(see here)](https://github.com/ysndr/nixos-config/blob/b062ddd6657011b9f2e491c99679d139ab906d87/configuration.nix#L139-141)
