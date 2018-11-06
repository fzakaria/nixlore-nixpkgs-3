From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Tue, 06 Nov 2018 17:52:44 +0000
Message-ID: <49684.rc231226505@nixpkgs.nixlore.dev>
In-Reply-To: <49684.patch.5cd08118d953@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.patch.5cd08118d953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r231226505
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ocaml.xml b/doc/languages-frameworks/ocaml.xml
> @@ -0,0 +1,101 @@
> [...]
> +buildDunePackage rec {
> +  pname = "wtf8";
> +  version = "1.0.1";
> +
> +  minimumOCamlVersion = "4.01";
> +
> +  src = fetchurl {
> +    url = "https://github.com/flowtype/ocaml-${pname}/releases/download/v${version}/${pname}-${version}.tbz";

In future this could be solved with the following trick:
```
fetchDuneRelease {
  url = "https://github.com/flowtype/ocaml-wtf8/releases/download/v${version}/ocaml-wtf8-${version}.tbz";
  sha256 = "1msg3vycd3k8qqj61sc23qks541cxpb97vrnrvrhjnqxsqnh6ygq";
};

fetchDuneRelease = { url, ... } @args : fetchurl (args // {
  url = "${url}#package.tar.bz2";
})
```

This would do the trick in the unpack phase.
