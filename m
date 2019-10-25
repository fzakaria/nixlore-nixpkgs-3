From: "v217" <v217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: failure building hoogle env
Date: Fri, 25 Oct 2019 10:20:49 +0000
Message-ID: <71900.c546296523@nixpkgs.nixlore.dev>
In-Reply-To: <71900@nixpkgs.nixlore.dev>
References: <71900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71900#issuecomment-546296523
X-GitHub-Login: v217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, my `/home/v/.config/nixpkgs/config.nix` is:
```nix
{
  packageOverrides = super: let self = super.pkgs; in
  {
    myHaskellEnv = self.haskellPackages.ghcWithHoogle
                     (haskellPackages: with haskellPackages; [
                       shh shh-extras Glob ghci-pretty                       
                     ]);
  };
}
```
The /nix folder is on the root partition which is formatted as btrfs  with zstd compression enabled.
I use Ubuntu 19.10, here is the entry from the `/etc/fstab`:
`UUID=5f7f9ccf-2282-415c-a8f0-c8ec13104b14 /               btrfs   defaults,ssd,compress-force,compress=zstd,subvol=@,autodefrag 0       1
`
I also have ghcide installed. Thanks!
