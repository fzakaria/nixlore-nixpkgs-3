From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding IntelliJ IDEA13 Community and Ultimate
Date: Wed, 25 Dec 2013 19:04:47 +0000
Message-ID: <1336.c31203818@nixpkgs.nixlore.dev>
In-Reply-To: <1336@nixpkgs.nixlore.dev>
References: <1336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1336#issuecomment-31203818
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo: You added gnugrep and coreutils to buildInputs but forgot to add them to the _wrapper_ :-)

Actually, it is only the wrapper that needs them (not buildInputs) because grep and coreutils is already part of stdenv and a string such as "${gnugrep}/bin" will be expanded just fine without gnugrep being in buildInputs.

In the following snippet, "src ? builtins.getAttr stdenv.system sources" looks wrong to me. What is supposed to happen here? Pick the stdenv.system attribute from non-existing sources attrset? Even if that worked, I don't think there is any reasonable way to have a default value for the "src" attribute. And the next parameter, "sources", is not referenced in the function body.

```
  buildIdea =
  { name, src ? builtins.getAttr stdenv.system sources, sources ? null, description, license }:
```

And nitpick: Please break the long argument list in the first line. Comma goes on the next line in column 0 and the "}:" goes on a line by itself in column 0.
