From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs overrides user-set colors
Date: Sat, 30 Jan 2016 22:26:14 +0000
Message-ID: <12704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12704
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On startup, after setting a color theme in .emacs, the colors seem to subsequently be overridden—but only partially, giving a situation where the text is white-on-white if the theme has white text.

To replicate, include color-theme in the set of provided packages, then use this .emacs:

```
(color-theme-initialize)
(color-theme-subtle-hacker)
```

Manually setting the color theme after startup is finished, works. I'm not sure how exactly this can be breaking, but break it does.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12704
