From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make netrc actually useful
Date: Wed, 23 May 2018 19:48:22 +0000
Message-ID: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The documentation of nix.conf says there is an option called `netrc-file` where one can define a path to a netrc file which includes credentials of different hosts that will be used when retrieving HTTP resources.

This seems like an awesome option and quite essential for Nix to be used in company environments where quite a lot of the sources to be fetched are private.

However, this option (`netrc-file`) only applies to the fetches that the Nix package manager itself executes. Most fetches are executed by `fetchurl` which uses `curl` inside a build sandbox. @cleverca22 suggested to use `fetchurlBoot`, which internally uses Nix itself to execute the fetch (without `curl`). This is a great function and indeed uses netrc behind the covers.

`fetchurlBoot` however cannot be used in a general manner. Overriding `fetchurl` doesn't seem possible because many packages depend on specific `fetchurl`/`curl` features.

`fetchurl` itself also has some (undocumented) support for generating a netrc file to be used by `curl`. This is less than ideal, because the credentials need to be imported as a netrc file that is being read from within the build sandbox, making it possible for credentials to leak into builds (or worse?).

What would be a good way to make netrc work in general for all (or most) fetchurl calls?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41000
