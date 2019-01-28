From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Mon, 28 Jan 2019 19:59:25 +0000
Message-ID: <53261.rc251570980@nixpkgs.nixlore.dev>
In-Reply-To: <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r251570980
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    ofxclient  
> +    ofxhome  
> +    ofxparse  
> +    pbr  
> +    pycparser  
> +    secretstorage  
> +    six  
> +  ] ++ (if useLedger then [ledger] else []) ++ (if useHledger then [hledger] else []);

using
```
++ stdenv.lib.optionals withLedger [ ledger ]
++ stdenv.lib.optionals withHledger [ hledger ];
```

Will do effectively the same thing, it's just you aren't defining the logic and the data values are doing it for you.
