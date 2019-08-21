From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uri: 2.2.0 -> 3.0.0
Date: Wed, 21 Aug 2019 06:30:41 +0000
Message-ID: <67008.c523316971@nixpkgs.nixlore.dev>
In-Reply-To: <67008@nixpkgs.nixlore.dev>
References: <67008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67008#issuecomment-523316971
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl thank you, looking at it, it fails with:

```
File "cohttp/src/dune", line 13, characters 29-37:
13 |  (libraries re stringext uri uri.sexp fieldslib sexplib0 bytes base64))
                                  ^^^^^^^^
Error: Library "uri.sexp" not found.
```

Looks like the latest release is using a different library as per https://github.com/mirage/ocaml-cohttp/commit/0895fba555cebfceb4d341f6c0bd5fb35432d724. Could we maybe update ```ocamlPackages.cohttp```?
