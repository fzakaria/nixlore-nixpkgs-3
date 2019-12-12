From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Thu, 12 Dec 2019 15:12:19 +0000
Message-ID: <75539.c565047664@nixpkgs.nixlore.dev>
In-Reply-To: <75539@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539#issuecomment-565047664
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I would be open to naming this in such a way that it does not imply that it is *the* only way to render command-line options and/or making the utility's behavior customizable (e.g. customizing how it handles lists or boolean-valued fields).  For example, conceptually this utility could take an additional record argument specifying how to handle each behavior (with default values so that the user can supply `{ }` for the common case):

```nix
encodeGNUCommandLine =
    { renderBool ? key: value: if value then " ${hyphenate key}" else ""
    , renderList ? key: values: ...
    , renderOption ? key: value: ...
    , ...
    }
    options: ...
```
