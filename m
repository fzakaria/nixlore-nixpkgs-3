From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some icons (SVG?) are not displayed in Xfce in 16.09beta172
Date: Sun, 17 Dec 2017 22:45:48 +0000
Message-ID: <18536.c352292070@nixpkgs.nixlore.dev>
In-Reply-To: <18536@nixpkgs.nixlore.dev>
References: <18536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18536#issuecomment-352292070
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to my configuration fixes it for me. See in the linked issue.

```
  environment.variables = {
     GDK_PIXBUF_MODULE_FILE = "$(ls ${pkgs.librsvg.out}/lib/gdk-pixbuf-*/*/loaders.cache)";
  };
```
@yegortimoshenko could you test it?
