From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Fri, 18 Jan 2019 11:14:14 +0000
Message-ID: <54150.c455512240@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-455512240
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So working from the code snippet from @jtojnar there would be two ways of specifying locks I think:
```nix
programs.dconf.dbs.<name> = {
  settings.<key> = "foo";
  locks = [];
  # Perhaps something like this too:
  lock = false; # whether to lock all keys
};
```
or
```nix
programs.dconf.dbs.<name>.<key> = {
  value = "foo";
  lock = true;
};
```
I don't think keys should be locked by default, as it's easy to revert keys back in eg. `dconf-editor`. As such putting all the locks in a separate array seems fine (though I guess we could support keys that are strings __or_ attrsets).

At that point we could build `gsettingsOverrides` on top of the dbs config.

Not sure if there's much point in supporting more than one setting file per db?
