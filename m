From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Wed, 12 Apr 2017 12:00:45 +0000
Message-ID: <24570.c293555242@nixpkgs.nixlore.dev>
In-Reply-To: <24570@nixpkgs.nixlore.dev>
References: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570#issuecomment-293555242
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edanaher Very nice investigation, thank you!

I've looked at this a bit and I don't think this can be fixed somehow. My understanding is that `config.users.users.sillyb.home` depends on `config.users.users` because `users.users` is of type `loaOf (submodule user)`, that is, an attribute set of submodules. So to determine what comes into that attribute set we need to evaluate it until at least keys become known (Nix is not lazy in attribute sets themselves, that is, to get something from a set you need to have the complete set with thunks in values). `rpcbind` adds a new key to the set, so it's evaluated -- and the ball keeps rolling.

Sadly I don't think we can do anything here -- as a workaround you can do:
```
let myUsers = { ... };
in
{
  users.users = myUsers;
  
}
```

and use `myUsers.sillyb.home`.
