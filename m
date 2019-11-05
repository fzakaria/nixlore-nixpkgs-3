From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cuda: make cudatoolkit & cudnn packages overrideable
Date: Tue, 05 Nov 2019 23:21:52 +0000
Message-ID: <72826.c550068525@nixpkgs.nixlore.dev>
In-Reply-To: <72826@nixpkgs.nixlore.dev>
References: <72826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72826#issuecomment-550068525
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm interested in how you would now override stuff. Maybe a short example in the commit message?

What I've done in a local repo today was:

```nix
{
  nixpkgs.overlays = [
    (self: super: { inherit (super.callPackage (super.path + "/pkgs/…/cudatoolkit") {
        addOpenGLRunpath = …;
     }) cudatoolkit_10; })
  ];
}
```

The probably ugliest part about this is that `super.path` has to be used and I've to re-import the package definition. Ideally each of the derivations would allow overriding.

Instead of the above `super.path` hack you can now do:

```nix
{
  nixpkgs.overlays = [
    (self: super: { inherit (super.cudatoolkitPackages.override {
        addOpenGLRunpath = …;
     }) cudatoolkit_10; })
  ];
}
```

Ideally we would be able to override each package. That is something I will work on in the next days once the more pressuring work has been done.
