From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make nix package easier to override
Date: Tue, 02 Jul 2019 13:10:16 +0000
Message-ID: <63857.c507669785@nixpkgs.nixlore.dev>
In-Reply-To: <63857@nixpkgs.nixlore.dev>
References: <63857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63857#issuecomment-507669785
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this seems to be due to my nixpkgs version.

In current 19.03 I get

```
nix-repl> nix.override { fromGit = true; }   
«derivation /nix/store/fgwdylhwqar9k3gb2mals714rfkhqsr1-nix-2.2.2.drv»
```

In my older nixpkgs version based on 18.03, I get

```
nix-repl> nix.override { fromGit = true; }    
error: anonymous function at /home/niklas/.../nixpkgs/pkgs/tools/package-management/nix/default.nix:1:1 called with unexpected argument 'fromGit', at /home/niklas/.../nixpkgs/lib/customisation.nix:129:65
```

Did anything change there?

They look pretty similar.

So probably this problem is already fixed, but it would still be cool to find out what the fix was.
