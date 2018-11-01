From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override options of modules (documentation wanted)
Date: Thu, 01 Nov 2018 12:38:55 +0000
Message-ID: <16884.c435027993@nixpkgs.nixlore.dev>
In-Reply-To: <16884@nixpkgs.nixlore.dev>
References: <16884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16884#issuecomment-435027993
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I *think* that's because `services.xserver` is not a submodule. I *think* this might work?

```
options.services.xserver.config = lib.mkOption {
  apply = old: "new";
};
```
