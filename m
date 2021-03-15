From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Mon, 15 Mar 2021 15:07:58 +0000
Message-ID: <36266.c799495500@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-799495500
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use multiple nixpkgs as inputs. Something like:

```
{
  inputs.nixpkgs-ruby-1-2-3.url = "github:nixos/nixpkgs/release-20.09";
  inputs.nixpkgs-ruby-3-2-1.url = "github:nixos/nixpkgs/release-19.09";
  outputs = { nixpkgs-ruby-1-2-3, nixpkgs-ruby-3-2-1 }: {
    ...
    ruby-1-2-3 = nixpkgs-ruby-1-2-3.legacyPackages.x86_64.ruby;
    ruby-3-2-1 = nixpkgs-ruby-3-2-1.legacyPackages.x86_64.ruby;
    ...
  };
}
```

However, I find this less than ideal, as you the full derivation will be huge (multiple openssls, glibc, etc).

I still think something like nixpkgs-ruby is a better way to go. Yes, you are not guaranteed the version of Ruby you're trying to use will work with the nixpkgs you are using, but when it does, you lock nixpkgs and nixpkgs-ruby and a next user is guaranteed the build will work.

Whenever you upgrade nixpkgs and the desired Ruby version does not build, then you can make the patches yourself (`.override`) or update `nixpkgs-ruby` so that the build-script is compatible with nixpkgs again.
