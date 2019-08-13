From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telega-server: init at 0.4.0
Date: Tue, 13 Aug 2019 07:15:20 +0000
Message-ID: <64977.c520718476@nixpkgs.nixlore.dev>
In-Reply-To: <64977@nixpkgs.nixlore.dev>
References: <64977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64977#issuecomment-520718476
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis @worldofpeace Thank you for the explanation! Personally, I don't use Nix for managing Emacs packages. So for me (and maybe others like me), it still might make sense to have the `telega-server` as a separate package. What do you think? 

If I understand correctly, I should add an override to the `melpa-packages.nix` (as part of this PR?), smth like this:

```nix
telega = super.telega.overrideAttrs (attrs: {
  buildInputs = (attrs.buildInputs or []) ++ [
    external.telega-server
  ];
```
Is that right?
