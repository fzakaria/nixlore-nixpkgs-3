From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Major tesseract improvements
Date: Sun, 16 Dec 2018 14:26:48 +0000
Message-ID: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Decouple Tesseract from the tessdata language corpus, thus allowing a
   lightweight installation for users that want to dynamically provide their
   language data via environment vars.
2. Most importantly, this allows users to override the supported languages without
   triggering a time-consuming recompilation. This brings a significant speed boost.
3. Provide all languages as individual derivations.

Here's a quick demo:
```nix
{ pkgs ? (import <nixpkgs> {})}:

with pkgs;
{
  inherit tesseract tesseract4;

  # Assemble the tessdata from individual language derivations without
  # downloading the whole tessdata corpus.
  # This downloads in a just a few seconds. Previously, this triggered a full
  # tessdata download (1.2 GB unzipped) + a full recompilation.
  tesseractWithCustomLangs = tesseract.override {
    enableLanguages = [ "eng" "fra" ];
  };

  # Low-level custom tessdata
  tesseractWithUserTessdata = tesseract.override {
    tessdata = [
      tesseract.languages.eng
      (fetchurl {
        url = "https://github.com/tesseract-ocr/tessdata/blob/3cf1e2df1fe1d1da29295c9ef0983796c7958b7d/tel.traineddata";
        sha256 = "1h4xn6ccd24hv4ps5kg53vk1cxfcqk6w4v1k48lps8f3zpn5aix8";
      })
    ];
  };
}
```
## Obsolete, historical content (for the archives)

### To be discussed:
I'd recommend that we provide all tessdata languages as individual derivations.
Bonuses:
  - Increased user friendliness.
  - Languages are no longer downloaded and stored twice in /nix/store
    (once as an individual derivation, once as part of languages.all).
    Although for `--optimise`d stores, the storage concerns are irrelevant.
  - We can get rid of some special-case handling in the tessdata definition in `default.nix`.

The extra maintenance burden is negligible due to the `get-language-hashes.sh` helper.

**Edit 2:**
We've arrived at the following:
Keep a simple, single fixed output drv combining all languages that's used by `pkgs.tesseract` and is cached by Hydra, as before. This keeps eval times low.
Provide individual derivations for all languages, but don't cache them with Hydra. These drvs are downloaded individually from the original repo source when `tesseract.enableLanguages` is modified.

**Edit:**
I've added a [commit](https://github.com/NixOS/nixpkgs/pull/52379/commits/51af0271b0f19cca9824ef64207cf8233c846971) that implements separate lang drvs.
The evaluation time of `nixpkgs.tesseract` (which includes all languages) is increased by 6.8% (361ms vs 338ms, via [hyperfine](https://github.com/sharkdp/hyperfine)) but I think the added flexibility and simplicity is worth the little extra eval time.

Here's a quick script to verify that the new tessdata files are identical to the old ones:
```
new=$(nix-build --no-out-link -E '(import <nixpkgs-this-PR>  { config = {}; overlays = []; }).tesseract')
old=$(nix-build --no-out-link -E '(import <nixpkgs-unstable> { config = {}; overlays = []; }).tesseract')
for lang in $new/share/tessdata/*.traineddata; do
    oldLang=$old/share/tessdata/$(basename $lang)
    if ! cmp $lang $oldLang; then
        echo $lang differs
        exit 1
    fi
done
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52379
base-commit: 8f9bd40d4165091221afc3be6b3bd331ce665f5b
