From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python27Packages.protobuf3_2 fails on nixos-17.09
Date: Wed, 15 Nov 2017 01:01:59 +0000
Message-ID: <31533.c344451866@nixpkgs.nixlore.dev>
In-Reply-To: <31533@nixpkgs.nixlore.dev>
References: <31533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31533#issuecomment-344451866
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar result with the patch 5b859e7c868b4fd068fdadee031a330a36fc9f2c. This still breaks on current `nixos-17.09`.
```
...
testSortingRepeatedScalarFieldsDefaultComparator_proto3 (google.protobuf.internal.message_test.MessageTest)
testSortingRepeatedScalarFieldsDefaultComparator_proto3(<module 'google.protobuf.unittest_proto3_arena_pb2' from '/tmp/nix-build-python2.7-protobuf-3.2.1.drv-0/protobuf-v3.2.1-src/python/google/protobuf/unittest_proto3_arena_pb2.py'>) ... ok
testUnknownFieldPrinting_proto2 (google.protobuf.internal.message_test.MessageTest)
testUnknownFieldPrinting_proto2(<module 'google.protobuf.unittest_pb2' from '/tmp/nix-build-python2.7-protobuf-3.2.1.drv-0/protobuf-v3.2.1-src/python/google/protobuf/unittest_pb2.py'>) ... ok
testUnknownFieldPrinting_proto3 (google.protobuf.internal.message_test.MessageTest)
testUnknownFieldPrinting_proto3(<module 'google.protobuf.unittest_proto3_arena_pb2' from '/tmp/nix-build-python2.7-protobuf-3.2.1.drv-0/protobuf-v3.2.1-src/python/google/protobuf/unittest_proto3_arena_pb2.py'>) ... ok
testAssertOversizeProto (google.protobuf.internal.message_test.OversizeProtosTest) ... ok
testSucceedOversizeProto (google.protobuf.internal.message_test.OversizeProtosTest) ... ok
testPackedFields (google.protobuf.internal.message_test.PackedFieldTest) ... ok
testUnpackedFields (google.protobuf.internal.message_test.PackedFieldTest) ... ok
testAssignInvalidEnum (google.protobuf.internal.message_test.Proto2Test)
It should not be possible to assign an invalid enum number to an ... ok
testFieldPresence (google.protobuf.internal.message_test.Proto2Test) ... ok
testGoldenExtensions (google.protobuf.internal.message_test.Proto2Test) ... ok
testGoldenPackedExtensions (google.protobuf.internal.message_test.Proto2Test) ... ok
testParsingMerge (google.protobuf.internal.message_test.Proto2Test)
Check the merge behavior when a required or optional field appears ... ok
testPickleIncompleteProto (google.protobuf.internal.message_test.Proto2Test) ... ok
testPythonicInit (google.protobuf.internal.message_test.Proto2Test) ... ok
testAssignUnknownEnum (google.protobuf.internal.message_test.Proto3Test)
Assigning an unknown enum value is allowed and preserves the value. ... ok
testCopyFromBadType (google.protobuf.internal.message_test.Proto3Test) ... ok
testFieldPresence (google.protobuf.internal.message_test.Proto3Test) ... ok
testIntegerMapWithLongs (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapAssignmentCausesPresence (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapAssignmentCausesPresenceForSubmessages (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapConstruction (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapDelete (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapFindInitializationErrorsSmokeTest (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapGet (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapItems (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapIterInvalidatedByClearField (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapIteration (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapIterationClearMessage (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapValidAfterFieldCleared (google.protobuf.internal.message_test.Proto3Test) ... ok
testMapsAreMapping (google.protobuf.internal.message_test.Proto3Test) ... ok
testMergeFrom (google.protobuf.internal.message_test.Proto3Test) ... /nix/store/iardp9h3g7cy0ynkmxs4qf73wwxbnrc2-stdenv/setup: line 1045: 24335 Segmentation fault      /nix/store/cs3g9k4vgazvlv25kp3akscdvdjc8675-python-2.7.14/bin/python2.7 nix_run_setup.py test
builder for ‘/nix/store/00ab68jypg42jxmfkqy1v4xywl3zv0ls-python2.7-protobuf-3.2.1.drv’ failed with exit code 139
error: build of ‘/nix/store/00ab68jypg42jxmfkqy1v4xywl3zv0ls-python2.7-protobuf-3.2.1.drv’ failed
```
As `3.2.0` is now served by the binary cache, I don't have an urgent problem anymore. I will try out to build it with sandboxing enabled in the next few days.
