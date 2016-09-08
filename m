From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XDG Configuration / Declarative Mime Types
Date: Thu, 08 Sep 2016 09:20:34 +0000
Message-ID: <18422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18422
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Would be great if we NixOS had support for declarative mime type definitions (I assume within environment):

```
environment.xdg.mimeTypes."text/nix" = {
  comment = {
    "" = "Nix Language File";
    "fr" = "...";
  };
  sub-class-of = "text/plain";
  globs = [ "*.nix" ];
};
```

I've got some initial work in my own configs [here](https://github.com/sheenobu/nixos/blob/cbc179b0c100ed876a7cca9d8ad858d5344f4edc/config/xdg.nix) but I wanted to open it up to input and create the issue to match the (eventual) PR.

I imagine environment.xdg also having options for things like [XDG user directories](https://wiki.archlinux.org/index.php/XDG_user_directories) but IIRC these can also be specified in NixOS via environment variables.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18422
