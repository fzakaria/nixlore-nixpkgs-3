From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Tue, 17 Sep 2019 13:30:39 +0000
Message-ID: <68035.c532221586@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-532221586
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I renamed the hook and added some documentation.
Unfortunately I could not compile the documentation: the makefile in doc/ just explodes:

Full error
```
$  make
(cd doc-support; nix-build)
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
/nix/store/ji86grg1g6pa9gk9i9vzkn2ii9dz4jb6-doc-support
make: Dépendance circulaire manual-full.xml <- manual-full.xml abandonnée.
xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
introduction.chapter.xml:1: parser error : Document is empty

^
manual.xml:8: element include: XInclude error : could not load introduction.chapter.xml, and no fallback was found
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.concatStrings.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.concatMapStrings.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.concatImapStrings.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.intersperse.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.concatStringsSep.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.concatMapStringsSep.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.concatImapStringsSep.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.makeSearchPath.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.makeSearchPathOutput.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.makeLibraryPath.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.makeBinPath.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.optionalString.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.hasPrefix.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.hasSuffix.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.hasInfix.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.stringToCharacters.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.stringAsChars.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.escape.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.escapeShellArg.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.escapeShellArgs.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.escapeNixString.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.toLower.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.toUpper.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.addContextFrom.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.splitString.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.removePrefix.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.removeSuffix.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.versionOlder.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.versionAtLeast.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.getVersion.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.nameFromURL.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.enableFeature.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.enableFeatureAs.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.withFeature.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.withFeatureAs.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.fixedWidthString.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.fixedWidthNumber.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.isCoercibleToString.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.isStorePath.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.toInt.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.readPathsFromFile.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.strings.fileContents.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.id.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.const.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.concat.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.or.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.and.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.bitAnd.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.bitOr.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.bitXor.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.bitNot.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.boolToString.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.mergeAttrs.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.flip.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.mapNullable.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.version.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.release.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.codeName.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.versionSuffix.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.revisionWithDefault.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.inNixShell.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.min.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.max.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.mod.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.compare.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.splitByAndCompare.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.importJSON.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.setFunctionArgs.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.functionArgs.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.trivial.isFunction.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.singleton.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.foldr.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.fold.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.foldl.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.foldl-prime.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.imap0.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.imap1.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.concatMap.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.flatten.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.remove.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.findSingle.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.findFirst.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.any.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.all.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.count.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.optional.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.optionals.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.toList.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.range.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.partition.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.groupBy-prime.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.zipListsWith.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.zipLists.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.reverseList.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.listDfs.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.toposort.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.sort.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.compareLists.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.naturalSort.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.take.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.drop.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.sublist.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.last.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.init.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.crossLists.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.unique.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.intersectLists.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.subtractLists.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.lists.mutuallyExclusive.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.traceIf.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.traceValFn.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.traceVal.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.traceSeq.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.traceSeqN.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.traceValSeqFn.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.traceValSeq.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.traceValSeqNFn.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.traceValSeqN.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.runTests.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.debug.testAllTrue.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.isOption.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.mkOption.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.mkEnableOption.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.mkSinkUndeclaredOptions.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.mergeEqualOption.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.getValues.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.getFiles.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.scrubOptionValue.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.literalExample.xml"
warning: failed to load external entity "functions/library/generated/overrides/lib.options.showOption.xml"
languages-frameworks/android.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:13: element include: XInclude error : could not load languages-frameworks/android.section.xml, and no fallback was found
languages-frameworks/haskell.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:18: element include: XInclude error : could not load languages-frameworks/haskell.section.xml, and no fallback was found
languages-frameworks/idris.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:19: element include: XInclude error : could not load languages-frameworks/idris.section.xml, and no fallback was found
languages-frameworks/ios.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:20: element include: XInclude error : could not load languages-frameworks/ios.section.xml, and no fallback was found
languages-frameworks/node.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:23: element include: XInclude error : could not load languages-frameworks/node.section.xml, and no fallback was found
languages-frameworks/python.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:26: element include: XInclude error : could not load languages-frameworks/python.section.xml, and no fallback was found
languages-frameworks/r.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:28: element include: XInclude error : could not load languages-frameworks/r.section.xml, and no fallback was found
languages-frameworks/rust.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:30: element include: XInclude error : could not load languages-frameworks/rust.section.xml, and no fallback was found
languages-frameworks/titanium.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:32: element include: XInclude error : could not load languages-frameworks/titanium.section.xml, and no fallback was found
languages-frameworks/vim.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:33: element include: XInclude error : could not load languages-frameworks/vim.section.xml, and no fallback was found
languages-frameworks/emscripten.section.xml:1: parser error : Document is empty

^
languages-frameworks/index.xml:34: element include: XInclude error : could not load languages-frameworks/emscripten.section.xml, and no fallback was found
make: *** [Makefile:75: manual-full.xml] Error 1
```
