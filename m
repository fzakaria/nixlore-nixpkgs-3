From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppCenter for Pantheon desktop with our Flatpak backend
Date: Sun, 19 Sep 2021 11:12:33 +0000
Message-ID: <70214.c922456241@nixpkgs.nixlore.dev>
In-Reply-To: <70214@nixpkgs.nixlore.dev>
References: <70214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70214#issuecomment-922456241
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say this works now. I can install, update and remove flatpaks.

![Screenshot from 2021-09-19 13-08-05](https://user-images.githubusercontent.com/91113/133925332-7211eeda-eaf9-49d9-966e-a9968b788eec.png)

I just had to enable flatpak support and install appcenter.

```
  services.flatpak.enable = true;
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  environment.systemPackages = with pkgs; [
    pantheon.appcenter
  ];
```

And add the elementary repo:

`flatpak remote-add --if-not-exists appcenter https://flatpak.elementary.io/repo.flatpakrepo`

@bobby285271 should we document these steps?
