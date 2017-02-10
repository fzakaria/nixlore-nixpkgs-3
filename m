From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/stlink update
Date: Fri, 10 Feb 2017 16:58:36 +0000
Message-ID: <22581.c278999377@nixpkgs.nixlore.dev>
In-Reply-To: <22581@nixpkgs.nixlore.dev>
References: <22581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22581#issuecomment-278999377
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rongcuid 

if you haven't done so already, add https://github.com/NixOS/nixpkgs-channels as remote.
```
git remote add channels https://github.com/NixOS/nixpkgs-channels.git
git fetch channels
```
Checkout `nixpkgs-unstable`
```
git checkout channels/nixpkgs-unstable
```
Cherry-pick this commit you made.
```
git cherry-pick 604a2f2f1871fbdf2555f9ec4957f303c4d696e7
```
Save it as a new branch named `stlink-update2` (note the 2)
```
git checkout -b stlink-update2
```
And force push to this PR
```
git push -f origin stlink-update2:stlink-update
```

cc maintainer @bjornfor
