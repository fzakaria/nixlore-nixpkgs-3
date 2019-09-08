From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't automatically login to KDE wallet
Date: Sun, 08 Sep 2019 17:36:10 +0000
Message-ID: <68316.c529224785@nixpkgs.nixlore.dev>
In-Reply-To: <68316@nixpkgs.nixlore.dev>
References: <68316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68316#issuecomment-529224785
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer The issue here is with the pam module then if it's not automatically unlocked.
~Do you use Plasma 5 which adds?~ (read it says you use KDE)
```
security.pam.services.sddm.enableKwallet = true;
```

I believe this was broken with lightdm and I've recently fixed it there
* #67917

Could you try using lightdm and see if there's a difference?
