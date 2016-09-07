From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wifi flakey on 16.09beta
Date: Wed, 07 Sep 2016 23:50:02 +0000
Message-ID: <18410.c245454225@nixpkgs.nixlore.dev>
In-Reply-To: <18410@nixpkgs.nixlore.dev>
References: <18410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18410#issuecomment-245454225
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has not been a problem since i disabled powersave via modprobe. but I did not have the need of this setting before.

```
boot.extraModprobeConfig = ''
    options iwlwifi power_save=0
'';
```
