From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-xfce-icon-theme: init at 2017-11-28
Date: Sun, 17 Dec 2017 22:43:46 +0000
Message-ID: <32745.c352291952@nixpkgs.nixlore.dev>
In-Reply-To: <32745@nixpkgs.nixlore.dev>
References: <32745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32745#issuecomment-352291952
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yellowgh0st it works that way.

I also made it a little more robust with the version numbers.

```
  environment.variables = {
     GDK_PIXBUF_MODULE_FILE = "$(ls ${pkgs.librsvg.out}/lib/gdk-pixbuf-*/*/loaders.cache)";
  };
```

![screenshot_2017-12-17_23-39-03](https://user-images.githubusercontent.com/91113/34084598-b7f996b2-e383-11e7-9a04-f57e36a5bf9d.png)
