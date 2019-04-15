From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The installation of linux kernel 5.0 hardened is broken
Date: Mon, 15 Apr 2019 19:20:51 +0000
Message-ID: <56931.c483383226@nixpkgs.nixlore.dev>
In-Reply-To: <56931@nixpkgs.nixlore.dev>
References: <56931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56931#issuecomment-483383226
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar problem here, the following workaround has solved it for me:
```
nixpkgs.overlays = [( self: super: rec {
    linux_5_0 = super.linux_5_0.override { modDirVersion = "5.0.7-hardened"; };
})];
```
