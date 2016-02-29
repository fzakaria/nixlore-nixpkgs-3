From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modules: How to specify an option is not optional?
Date: Mon, 29 Feb 2016 15:00:03 +0000
Message-ID: <13560.c190247573@nixpkgs.nixlore.dev>
In-Reply-To: <13560@nixpkgs.nixlore.dev>
References: <13560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13560#issuecomment-190247573
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the user never used the option anywhere, and if one doesn’t know how the module system works (aka that it eats its own dogfood), it might lead to serious self-doubt (“but I didn’t use it _anywhere_. I checked _everything_”).

On the other hand that would be trivially resolved by an error message structured like this:

```
error: The option `services.isso.config' is used at `…/nixpkgs/nixos/modules/…/isso.nix:49 but not defined.
```

I wonder if it’s possible to get the line number in this context?
In my experience error messages without line numbers are relatively unhelpful.
