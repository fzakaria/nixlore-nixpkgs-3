From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: NixOS module is broken because of /share/fish/vendor_completions.d
Date: Sun, 03 Jul 2016 23:34:46 +0000
Message-ID: <16614.c230182205@nixpkgs.nixlore.dev>
In-Reply-To: <16614@nixpkgs.nixlore.dev>
References: <16614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16614#issuecomment-230182205
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems `environment.pathsToLink = [ "/share" ];` which is enabled by e.g. KDE and some others:
```
nix-build -E '(import <nixpkgs/nixos> { configuration = { programs.fish.enable = true; environment.pathsToLink = ["/share"]; }; }).vm'
```
