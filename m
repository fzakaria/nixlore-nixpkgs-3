From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia: expose nvidia_x11_legacy390
Date: Fri, 21 Dec 2018 06:32:54 +0000
Message-ID: <51294.c449275190@nixpkgs.nixlore.dev>
In-Reply-To: <51294@nixpkgs.nixlore.dev>
References: <51294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51294#issuecomment-449275190
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nek0 , what did you do to make it work?

I put this in my configuration.nix and it didn't do anything:
```
  nixpkgs.config = {
    allowUnfree = true;
    
    packageOverrides = super: let self = super.pkgs; in
    {
        linuxPackages = super.linuxPackages_latest.extend (self: super: {
          nvidiaPackages = super.nvidiaPackages // {
            stable = self.nvidiaPackages.stable_390;
          };
        });
    };
  }; 
```
