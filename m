From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module.args.name gets merged on assignment
Date: Mon, 28 Jan 2019 09:29:24 +0000
Message-ID: <53458.c458054715@nixpkgs.nixlore.dev>
In-Reply-To: <53458@nixpkgs.nixlore.dev>
References: <53458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-458054715
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem might be located here: https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L375

But then the question becomes, should the `name` be inherited? What about:
```
  o2.foo = config.o1.bar;
```

Surely `foo` is expected to be the name.
