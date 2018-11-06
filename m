From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Tue, 06 Nov 2018 07:57:24 +0000
Message-ID: <49703.c436162272@nixpkgs.nixlore.dev>
In-Reply-To: <49703@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#issuecomment-436162272
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT overriding the `linuxPackages` derivation can achieve the same. EG:

~~~
  nixpkgs.config =
  {
    packageOverrides = super: let self = super.pkgs; in
    {
      linuxPackages = super.linuxPackages_4_18.extend (self: super: {
        nvidiaPackages = super.nvidiaPackages // {
          stable = self.nvidiaPackages.stable_390;
        };
      });
    };
};
~~~
