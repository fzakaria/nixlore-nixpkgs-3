From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update my pkgs
Date: Sun, 15 May 2016 12:15:59 +0000
Message-ID: <15475.c219282455@nixpkgs.nixlore.dev>
In-Reply-To: <15475@nixpkgs.nixlore.dev>
References: <15475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15475#issuecomment-219282455
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to add that to your failing derivation:

``` nix
{
    LC_ALL = "en_US.UTF-8";
    buildInputs = with self; [ pkgs.glibcLocales ];
}
```
