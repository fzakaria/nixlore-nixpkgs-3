From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make fish easily configurable as a default shell
Date: Wed, 11 Feb 2015 17:28:37 +0000
Message-ID: <5331.c73924061@nixpkgs.nixlore.dev>
In-Reply-To: <5331@nixpkgs.nixlore.dev>
References: <5331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5331#issuecomment-73924061
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ht@nereus:~]$ nix-shell -p fish --command fish
Welcome to fish, the friendly interactive shell
Type help for instructions on how to use fish
ht@nereus ~> export FOO="BAR"
fish: Unknown command 'export'
ht@nereus ~> FOO="BAR"
fish: Unknown command 'FOO=BAR'. Did you mean 'set FOO BAR'? See the help section on the set command by typing 'help set'.
ht@nereus ~> 
```

And even it if it were compatible, the module doesn't even correctly set up an initialization file from which to source `${config.system.build.setEnvironment}`.
