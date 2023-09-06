From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I fix a corrupt manifest.nix?
Date: Wed, 06 Sep 2023 04:42:42 +0000
Message-ID: <18279.c1707646614@nixpkgs.nixlore.dev>
In-Reply-To: <18279@nixpkgs.nixlore.dev>
References: <18279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18279#issuecomment-1707646614
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow i ran into this issue this morning. For me it was essential to clear
```
~/.local/state/nix/profiles
```
then run
```
sudo nix-collect-garbage -d
```
then reinstall my home-manager profile as usual. Note that this is dangerous and could eat your dog
