From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Wed, 17 Jun 2020 15:12:17 +0000
Message-ID: <88928.c645436135@nixpkgs.nixlore.dev>
In-Reply-To: <88928@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#issuecomment-645436135
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  fields are correct

No, they are not.

From your file:

```
license = stdenv.lib.licenses.gpl3;
platforms = platforms.x86_64;
```

My suggestions (you marked as resolved but you did not apply them):

```
license = licenses.gpl3;
platforms = [ "x86_64-linux" ];
```
