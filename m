From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Wed, 04 Sep 2019 23:55:07 +0000
Message-ID: <67423.c528137652@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#issuecomment-528137652
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've updated this PR to put `jupyterlab` and `jupyterlab_server` in the top-level `pkgs.*` set, while replacing the ones in `pythonPackages.*` with a `throw` mentioning they've been moved.

I opted to still use `overrideScope'` in `all-packages.nix` however, because it's just less boilerplate. This is what I'm using to override the package set:
```nix
python3.pkgs.overrideScope' (self: super: {
  jsonschema = self.jsonschema3;
})
```

vs. what you'd need to write to achieve the same with `.override`:
```nix
(python3.override (old: {
  packageOverrides = lib.composeExtensions
    (old.packageOverrides or (self: super: {}))
    (self: super: {
      jsonschema = self.jsonschema3;
    });
})).pkgs
```

(if I leave out the `composeExtension` part, the previous `packageOverrides` of `python3` would be ignored)

So I think it's a good idea to merge https://github.com/NixOS/nixpkgs/pull/67422 because it simplifies this kind of thing a lot.
