From: "tanzeelrana" <tanzeelrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't load .so/.DLL for: /nix/store .... GLIBC_PRIVATE not defined in file libc.so.6 with link time reference)
Date: Tue, 21 Nov 2017 23:53:16 +0000
Message-ID: <31846.c346199150@nixpkgs.nixlore.dev>
In-Reply-To: <31846@nixpkgs.nixlore.dev>
References: <31846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31846#issuecomment-346199150
X-GitHub-Login: tanzeelrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @domenkozar  you mean 

nix-build -A haskellPackages.aeson --check

not

nix-build -A haskellPackages..aeson --check

I tried these steps and I get the following warning: 
`   Data/Aeson/Types/FromJSON.hs:470:3: warning: [-Winline-rule-shadowing]
    Rule "FromJSONKeyCoerce: fmap id" may never fire
      because ‘id’ might inline first
    Probable fix: add an INLINE[n] or NOINLINE[n] pragma for ‘id’`

And it gives me an error : 

`warning: rewriting hashes in ‘/nix/store/dy6fgcgjabf9akc7wkb9pna4nrzjd8ci-aeson-1.1.2.0-doc’; cross fingers
warning: rewriting hashes in ‘/nix/store/z07gd9fvzr65vp65yjqypldp3zvxar32-aeson-1.1.2.0’; cross fingers
error: derivation ‘/nix/store/xfzsgd0g6bzak43mndw1z8953bgny7sy-aeson-1.1.2.0.drv’ may not be deterministic: output ‘/nix/store/z07gd9fvzr65vp65yjqypldp3zvxar32-aeson-1.1.2.0’ differs`
