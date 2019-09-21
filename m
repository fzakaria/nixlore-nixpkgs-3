From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palemoon: 28.7.0 -> 28.7.1
Date: Sat, 21 Sep 2019 17:22:49 +0000
Message-ID: <69206.c533815310@nixpkgs.nixlore.dev>
In-Reply-To: <69206@nixpkgs.nixlore.dev>
References: <69206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69206#issuecomment-533815310
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at
```
Notification center failed: Install the python dbus module to get a notification when the build finishes.
```

it checks for the existence of a dbus session bus to provide a notification.
On a build on hydra this won't happen, so likely the reason why it doesn't try to bring in that additional buildtime dependency.
My advice would be to completely remove that code with a patch. It's not friendly for a nix build.
