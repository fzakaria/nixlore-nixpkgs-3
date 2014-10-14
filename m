From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: aspell doesn't work
Date: Tue, 14 Oct 2014 17:09:50 +0000
Message-ID: <4521.c59080831@nixpkgs.nixlore.dev>
In-Reply-To: <4521@nixpkgs.nixlore.dev>
References: <4521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4521#issuecomment-59080831
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so this is a known problem, aspell needs an environment variable telling it where the dictionaries are, and this gets set in NixOS but not in the nixpkgs environment script:

```
$ nix-env -iA nixpkgs.aspell nixpkgs.aspellDicts.en
[...]
$ aspell dump dicts
[nothing]
$ ASPELL_CONF="dict-dir $HOME/.nix-profile/lib/aspell" aspell dump dicts
en
en-variant_0
en-variant_1
en-variant_2
[...]
```

We don't have a good way to set this automatically yet, sorry.
