From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 12 Nov 2017 09:46:52 +0000
Message-ID: <31150.c343724999@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-343724999
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I can generate a hello project with a libc dependencies. However carnix fails to build since sqlite is missing.
I had to add `sqlite` to `buildInputs`:

```
(carnix.overrideAttrs (old: {
  buildInputs = old.buildInputs ++ [
    sqlite
  ];
}))
```

How are dependencies on rust-foreign libraries supposed to be handled with carnix? For ruby we have a file like this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix
