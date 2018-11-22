From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs: introduce `package-list.nix` and `trivialPackages` stage
Date: Thu, 22 Nov 2018 10:07:35 +0000
Message-ID: <50643.c440978721@nixpkgs.nixlore.dev>
In-Reply-To: <50643@nixpkgs.nixlore.dev>
References: <50643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50643#issuecomment-440978721
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping. I see thumbs down, but can I have an explanation why? I see no reason not to proceed in this way except for the churn. And the churn won't be too much of an issue if we migrate in tiny installments (i.e. if we agree to merge the infra from the first commit and start adding new packages there).

Concerning package arguments, I think the better policy to doing what the current policy does is switching to using the following method:

Now:

```
in package:
  { stdenv, package }: ...

in all-packages:
  xxx = callPackage ... { package = package_version; };
```

After:

```
in package:
  { stdenv, package_version, package ? package_version }: ...

in all-packages:
  xxx = callPackage ... { };
```
