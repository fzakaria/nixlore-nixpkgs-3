From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Sat, 19 Jan 2019 11:03:59 +0000
Message-ID: <54266.c455770472@nixpkgs.nixlore.dev>
In-Reply-To: <54266@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#issuecomment-455770472
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch think of it as gradual transition towards ideal world described in https://github.com/NixOS/nixpkgs/pull/44196#issue-204647086

I'll copy an example from that PR:
```
  # Change a package dependency. Like any ordinary package, as opposed as today.
  (self: super: {
    interpreter27Packages = super.interpreter27Packages // {
      # Will change foo within bar, baz, qux (as expected).
      foo = super.interpreter27Packages.foo.override { libxml = null; };
    };
  })
```
My proposed "ugly boolean hack" would allow to convert this to
```
  # Will also override foo within bar, baz, qux
  (self: super: with super.interpreter27Packages; {
    interpreter27Packages.foo = foo.override { libxml = null; };
  })
```
And, just to refresh memory, this is how it's done nowadays:
```
self: super: rec {
  interpreter27 = super.interpreter27.override {
    # Careful, we're using a different self and super here!
    packageOverrides = self: super: {
      foo = super.foo.override { libxml = null; };
    };
  };
  interpreter27Packages = interpreter27.pkgs;
}
```
Think of this "ugly boolean flags" as NixOS options, which guide overlays fixpoint on how to converge to final result. They bring one feature from extensible record proposal - merge of sets - to current nixpkgs. This doesn't remove the need for https://github.com/NixOS/nixpkgs/pull/44196#issue-204647086, however in this PR I've made it possible actually override python dependencies with simple `//`

We also have discusses with @ottidmes in IRC, that flag should be renamed to `xxxxMergeable`. This would please @edolstra .
