From: "zackelan" <zackelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.libinput: Allow configuration by input type
Date: Wed, 22 Apr 2020 06:26:09 +0000
Message-ID: <75007.c617577348@nixpkgs.nixlore.dev>
In-Reply-To: <75007@nixpkgs.nixlore.dev>
References: <75007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75007#issuecomment-617577348
X-GitHub-Login: zackelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make the workaround explicit for anyone else running into this, I added the additionalOptions line to this part of my config:

```
services.xserver.libinput = {
  enable = true;
  naturalScrolling = true; 
  additionalOptions = ''MatchIsTouchpad "on"'';
};
```

This was an annoying bug to chase down in my 20.03 upgrade - everything worked perfectly except my mouse scroll wheel was now backwards. As far as I can tell this will affect every user who a) has natural scrolling enabled for their touchpad and b) uses an external mouse with a scroll wheel.

Perhaps `cfg.naturalScrolling` could be defaulted to `null` instead of `false`? That would allow an `optionalString` check similar to what's done with `cfg.scrollButton` just one line below. If it's null, then NaturalScrolling wouldn't have a value in the catch-all InputClass, and I could then configure it however I wanted to with custom `inputClassSections`.
