From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X server not listening even with xserver.enableTCP
Date: Thu, 06 Feb 2020 13:22:19 +0000
Message-ID: <25125.c582903060@nixpkgs.nixlore.dev>
In-Reply-To: <25125@nixpkgs.nixlore.dev>
References: <25125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25125#issuecomment-582903060
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens on SDDM as well. I was able get it working using:

```nix
{
  services.xserver.enableTCP = true;
  services.xserver.displayManager.xserverArgs = [ "-listen tcp" ]; # Probably not necessary
  services.xserver.displayManager.sddm.extraConfig = ''
    [X11]
    ServerArguments=-listen tcp
  '';
}
```

Could be relevant: https://github.com/sddm/sddm/issues/325
