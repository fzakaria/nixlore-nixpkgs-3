From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewer hash mismatch
Date: Sun, 20 Dec 2015 08:27:36 +0000
Message-ID: <11840.c166083069@nixpkgs.nixlore.dev>
In-Reply-To: <11840@nixpkgs.nixlore.dev>
References: <11840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11840#issuecomment-166083069
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because TeamViewer doesn't have stable URLs for their .debs (or any installers actually). They know about it, ~~and don't really care (see also #970)~~ (EDIT: actually, it looks like they have those now, but they are only used in unstable). You can use nixpkgs.config.teamviewer10.sha256 to override the current hash:

```
nixpkgs.config.teamviewer10.sha256 = "0j4al1wns22aaxn78s1c99kxxvkffi8lpdqk780h0nx2g4vcj96n";
```

About the nix-env question: you need allowUnfree in ~/.nixpkgs/config.nix for that (nix-env won't look at configuration.nix). But TeamViewer won't work without the service anyway.
