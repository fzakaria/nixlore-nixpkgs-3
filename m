From: "oforero" <oforero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support High Sierra on Darwin
Date: Tue, 01 Aug 2017 07:41:44 +0000
Message-ID: <27318.c319293841@nixpkgs.nixlore.dev>
In-Reply-To: <27318@nixpkgs.nixlore.dev>
References: <27318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27318#issuecomment-319293841
X-GitHub-Login: oforero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cloned the official repo instead of @copumpkin's fork. And switch the branch to staging.

Now it proceeds a lot more and then fails in a different way:
```
Undefined symbols for architecture x86_64:
  "_host_zone_info", referenced from:
     -reexported_symbols_list command line option
ld: symbol(s) not found for architecture x86_64

```
I guess it is the price to pay for being in Beta. I think I have to spend some more time learning the basics of nix.
Is there some very good examples of how to create/upgrade a package definition? for example what if I wanted to give a shot at having GCC 7.1 in Nix, the latest one I can find is 5.4

<edit>
I see that there are derivations for many versions, however, `nix-env -qa` only see version 5.4, I would appreciate a pointer to a document that explains how the package derivations are found and how to install specific ones.
