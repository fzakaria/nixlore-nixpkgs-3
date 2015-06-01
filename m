From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontconfig: font names fonts instead of strings
Date: Mon, 01 Jun 2015 12:14:43 +0000
Message-ID: <8114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8114
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I add something like:

```
fonts.fontconfig.defaultFonts.monospace = [ "Source Code Pro" ];
```

I have to manually make sure `pkgs.source-code-pro` is available.

How about adjusting it to make

```
….monospace = [ pkgs.source-code-pro ]
```

(or similar) possible? This can then automatically fetch the dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8114
