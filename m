From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Sat, 20 Jan 2018 23:13:06 +0000
Message-ID: <34084.c359209651@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-359209651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would adding the following to your configuration work?

```
programs.chromium = {
    enable = true;
    extensions = [ "gbchcmhmhahfdphkhkmpfmihenigjmpp" ];
};
```

See [chromium](https://github.com/NixOS/nixpkgs/blob/b5f4db21706b0bcd579697f87b0f45b771cfac32/nixos/modules/programs/chromium.nix) module.
