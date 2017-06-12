From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: add imagePreviewSupport option and make previews work out of the box
Date: Mon, 12 Jun 2017 13:10:00 +0000
Message-ID: <26453.c307784347@nixpkgs.nixlore.dev>
In-Reply-To: <26453@nixpkgs.nixlore.dev>
References: <26453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26453#issuecomment-307784347
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose is to show that `w3m` is in fact optional if you disable
image previews. A lot of packages do the same. I was too lazy to add an
assert because the build time is tiny anyway.

Since there seems to be no standard which "pattern" to use

    { optionSupport ? ..., package ? null }
    assert optionSupport -> package != null;
    ... and be sure to not use the package when optionSupport is false ..
    and then evaluate as .override { optionSupport = false; }
    ... or don't ...
    and then evaluate as .override { optionSupport = false; package = null; }

    This pattern requires the least amount of knowledge on the user
    part. You callPackages without some of the optional packages and it
    will work. I prefer this.

or

    { optionSupport ? ..., package }
    and then
    ... and be sure to not use the package when optionSupport is false ..
    and then evaluate as .override { optionSupport = false; }
    ... or don't ...
    and then evaluate as .override { optionSupport = false; package = null; }

    Okay in nixpkgs context, but can't be evaluated with callPackages
    without some of the optional packages.

or

    { package ? null }
    ... and depend on package being null when the optionSupport should be disabled ...
    and then evaluate as .override { package = null; }

    This works like the first pattern, but can't be overriden by
    `nixpkgs.config`, which I love and use extensively.

or

    { package }
    ... and depend on package being null when the optionSupport should be disabled ...
    and then evaluate as .override { package = null; }

    Many people prefer this because it the least amount of typing in the
    package expression, but I hate it. `buildInputs` ignoring nulls is a
    hack that should be discouraged, IMO.

I do one of the first two whichever it is I feel like ATM. I can either
add an assert, or remove the null. Whichever you prefer, I don't really
care in this case.
