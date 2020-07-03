From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: add library path to lt_dladdsearchdir
Date: Fri, 03 Jul 2020 22:39:02 +0000
Message-ID: <68488.c653690162@nixpkgs.nixlore.dev>
In-Reply-To: <68488@nixpkgs.nixlore.dev>
References: <68488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68488#issuecomment-653690162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look reasonable. Future updates can break any customizations and I prefer when the breakage is loud so that we can be aware of it and fix it. Since this was not caught by the project tests adding a derivation checking if this still works to `passthru.tests` would be a good idea.

---

Looks like `xmlSecCryptoDLLoadLibrary` [only takes](https://github.com/lsh123/xmlsec/blob/c882d225f87194a8d457ad61ee23ff4befdb86c7/src/dl.c#L394) crypto library name like `openssl` or `nss` and then it constructs `libxmlsec1-nss` library name, which is `lt_dlopen`ed

1. https://github.com/lsh123/xmlsec/blob/c882d225f87194a8d457ad61ee23ff4befdb86c7/src/dl.c#L442
2. https://github.com/lsh123/xmlsec/blob/c882d225f87194a8d457ad61ee23ff4befdb86c7/src/dl.c#L451
3. https://github.com/lsh123/xmlsec/blob/c882d225f87194a8d457ad61ee23ff4befdb86c7/src/dl.c#L118
4. https://github.com/lsh123/xmlsec/blob/c882d225f87194a8d457ad61ee23ff4befdb86c7/src/dl.c#L252

so alternately, we could hard-code the absolute path within `xmlSecCryptoDLLibraryConstructFilename`. That might have the benefit that any future changes would complain loudly by breaking tests but it would require us to include the file extension too.
