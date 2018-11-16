From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 16 Nov 2018 18:24:03 +0000
Message-ID: <48637.c439482283@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-439482283
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You only can have one thing: elementary default plank config or your previous config. A warning and maybe backup instructions should be fine. Then the user can decide what he wants.

I think this would suffice as instruction
```
# To Backup
cp -r ~/.config/plank .
dconf dump /net/launchpad/plank/docks/ > plank.dconf

# To Reset
rm -rf ~/.config/plank
dconf reset -f /net/launchpad/plank/docks/

# To Restore
rm -rf ~/.config/plank
cp -r plank ~/.config/plank
dconf load /net/launchpad/plank/docks/ < plank.dconf
```
