From: "AshleyYakeley" <AshleyYakeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MATE: no screen lock after suspend
Date: Tue, 28 Feb 2023 22:09:15 +0000
Message-ID: <81434.c1448990764@nixpkgs.nixlore.dev>
In-Reply-To: <81434@nixpkgs.nixlore.dev>
References: <81434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81434#issuecomment-1448990764
X-GitHub-Login: AshleyYakeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for home-manager:
```
services.screen-locker =
{
    enable = true;
    lockCmd = "mate-screensaver-command --lock";
};
```
