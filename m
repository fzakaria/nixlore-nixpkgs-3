From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to set GTKLookAndFeel in Java (Swing) applications
Date: Wed, 29 May 2024 09:50:29 +0000
Message-ID: <12472.c2137006186@nixpkgs.nixlore.dev>
In-Reply-To: <12472@nixpkgs.nixlore.dev>
References: <12472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12472#issuecomment-2137006186
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this issue with the following options in a devshell on Ubuntu WSL.
The Java options fix the "Cannot load GTKLookAndFeel" and the FONTCONFIG_FILE option fixes an error that occurred after I fixed the GTK bug.

```
FONTCONFIG_FILE = pkgs.makeFontsConf {
  # required for burpsuite
  fontDirectories = [ pkgs.dejavu_fonts ];
};
_JAVA_OPTIONS = "-Dswing.defaultlaf=com.sun.java.swing.plaf.motif.MotifLookAndFeel";
```
