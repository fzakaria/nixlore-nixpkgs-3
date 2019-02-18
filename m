From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_10_x.@angular/cli: init at 7.3.1
Date: Mon, 18 Feb 2019 13:15:24 +0000
Message-ID: <55691.c464727506@nixpkgs.nixlore.dev>
In-Reply-To: <55691@nixpkgs.nixlore.dev>
References: <55691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55691#issuecomment-464727506
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did build it and was able to `ng new my-app; cd my-app; ng serve --open`.

I wasn't able to get this in nix-shell working, most likely due to the "@" in the attribute name:

```
⇒  nix-shell -p "nodePackages_10_x.@angular/cli" -I nixpkgs=$PWD --run zsh              
error: syntax error, unexpected '@', expecting ID or OR_KW or DOLLAR_CURLY or '"', at (string):1:112
```

… but given there's also `@vue/cli`, `@webassemblyjs/cli` etc., I'd rather see this a bug nix nix-shell, not a problem with how it's named here.
