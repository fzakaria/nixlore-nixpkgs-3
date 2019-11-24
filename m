From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` breaks local module building
Date: Sun, 24 Nov 2019 17:34:05 +0000
Message-ID: <73743.c557910131@nixpkgs.nixlore.dev>
In-Reply-To: <73743@nixpkgs.nixlore.dev>
References: <73743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73743#issuecomment-557910131
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attached is the error- its about using local path ...
```
building '/nix/store/ck0dfbxr38mj1qpr85zsg2283i434m3v-options-docbook.xml.drv'...
          <string value="/home/UJAH/STUFF/nixpkgs/nixos/modules/programs/onedrive.nix" />
The manual appears to depend on the location of Nixpkgs, which is bad
since this prevents sharing via the NixOS channel.  This is typically
caused by an option default that refers to a relative path (see above
for hints about the offending path).
```
