From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: gomuks-web
Date: Mon, 21 Dec 2026 11:17:23 +0000
Message-ID: <605450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605450
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221111723.enfn5VfMY58XJb04klrXs5YqutGcb89xD-xU5RSfqCM@z>

### Nixpkgs Revision

ae4541ea869b892618dc1ab851f5559c833a22ff

### Introduction

Building **gomuks-web** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A gomuks-web && nix-build '<nixpkgs>' -A gomuks-web --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#gomuks-web && nix build nixpkgs#gomuks-web --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A gomuks-web)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#gomuks-web)
```
### Diffoscope log
```console
Too big to include in full, the cut parts are more asset suffixes.

--- /nix/store/bjq4xcvyiyk4zc5pa4zx9lakbbwwfd5q-gomuks-web-26.12
+++ /nix/store/bjq4xcvyiyk4zc5pa4zx9lakbbwwfd5q-gomuks-web-26.12.check
│   --- /nix/store/bjq4xcvyiyk4zc5pa4zx9lakbbwwfd5q-gomuks-web-26.12/bin
├── +++ /nix/store/bjq4xcvyiyk4zc5pa4zx9lakbbwwfd5q-gomuks-web-26.12.check/bin
│ │   --- /nix/store/bjq4xcvyiyk4zc5pa4zx9lakbbwwfd5q-gomuks-web-26.12/bin/gomuks-web
│ ├── +++ /nix/store/bjq4xcvyiyk4zc5pa4zx9lakbbwwfd5q-gomuks-web-26.12.check/bin/gomuks-web
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -2498,42 +2498,42 @@
│ │ │  expected %s event but got %sincompatible %YAML directivetag handle must not be emptytag handle must end with '!'tag prefix must not be emptywhile parsing a flow mappinginvalid trailing UTF-8 octetfound unknown directive nameyaml: unmarshal errors:
│ │ │    %sunsupported database dialect/usr/local/share/mime/globs2text/calendar; charset=utf-8unsupported olm message typeGenerated cross-signing keysMaster key of user not foundEvent decrypted successfullycreating inbound olm sessionFailed to delete olm sessionupdating session in databaseFailed to update device listDidn't get any keys for userEncrypted event successfullyFailed to fetch missing keysfailed to export session: %wfailed to import session: %wreceived new key from deviceResponding to secret requestfailed to clear children: %wwebpEncodeRGB: bad argumentsapplication/vnd.ms-publisherapplication/vnd.sun.xml.calcapplication/x-zip-compressedapplication/x-rar-compressedtext/vnd.familysearch.gedcomapplication/vnd.tcpdump.pcaptile size exceeds image sizefailed to decode FLOE headerattachments.FLOEFile: %w: %sgif: reading color table: %sattachment; filename="trace"Could not enable tracing: %sfastEncoder: Reset with dictSet your global display nameOpen the room state explorercannot convert %s to INTEGERPRAGMA writable_schema = %d;missing style name attributeinvalid background colour %qget-dispatch-macro-characterinvoke-restart-interactivelyset-dispatch-macro-charactertwo-way-stream-output-streamdefine-globalized-minor-modewith-tramp-progress-reporterbool-vector-count-populationcombine-after-change-executecurrent-window-configurationfind-operation-coding-systeminternal-face-x-get-resourcenext-read-file-uses-dialog-pregister-code-conversion-mapset-process-datagram-addressset-process-filter-multibyteset-window-combination-limitthis-single-command-raw-keyswindow-redisplay-end-trigger\b(try_files|tls|log|bind)\b^(=>)(\s*)([^\s]+)(\s+)(.+)$(?<!\$)(\$)([a-zA-Z_][\w.]*)([\t ]+)([^\r\n]+)(\r?\n|\Z)( *)([^, \]\n]+)([^,\]\n]+)?Telemetry::Instrument::Usage(?<=^|\b|\s)(ms|m|rx)\b(\s*)^( *\.\.)(\s*)(\[.+\])(.*?)$embedded/morrowindscript.xmlembedded/protocol_buffer.xml-//w3c//dtd html 3.2 draft//-//w3c//dtd html 3.2 final//ms-settings-emailandaccountsfailed to calculate hash: %w%w: failed to decode mac: %winput too small (truncated?)the input base64 was invalidmultipart: message too largemultipart: boundary is emptytext/plain; charset=utf-16betext/plain; charset=utf-16leinvalid byte in chunk lengthforgetting unknown stream idhttp2: Transport received %sinvalid proxy address %q: %vcrypto/rsa: decryption errorcannot parse URI host %q: %vx509: invalid RSA public keyx509: invalid DSA public keyx509: invalid DSA parametersx509: negative serial numberx509: unknown elliptic curvecurrent time %s is before %scrypto/aes: counter overflowpending ASN.1 child too longaccess-control-allow-headersaccess-control-allow-methodsbig: misuse of expNNWindowedlog/syslog: invalid priority10-mark-ratchetable-keys.sql19-megolm-session-source.sqlmimetypeapplication/epub+ziplzw: reader/writer is closedriff: list subchunk too longvp8: too much data to decodevp8l: too many Huffman treesinconsistent function %p: %dcpu profiling already in useerror reading batch M ID: %werror reading batch size: %w
│ │ │  Search range: from 0 to %v
│ │ │  DetECDSA P-256 SHA2-512 signmldsa: invalid random lengthasn1: string not valid UTF-8fips140: verified code+data
│ │ │  OneTimeKeyMessage decode: %w__recip_version1.0_#00000000input too big, must be < 2GBLiteralAfterLoop_LeftToRightSet[%d]:     distance=%d %s
│ │ │  duplicate capture group nameinvalid P224Element encodinginvalid P384Element encodinginvalid P521Element encodingView gomuks version and quit.Updating from build %d to %d
│ │ │  syntax error scanning booleansync.WaitGroup.Wait (durable)SIGPIPE: write to broken pipeSIGPWR: power failure restartexecuting on Go runtime stackruntime: mmap: access denied
│ │ │ +/cpu/classes/idle:cpu-seconds/cpu/classes/user:cpu-seconds/gc/heap/allocs-by-size:bytes/gc/stack/starting-size:bytesgc done but gcphase != _GCoffruntime: marking free object scanObject of a noscan objectaddspecial on invalid pointerruntime: summary max pages = runtime: levelShift[level] = doRecordGoroutineProfile gp1=runtime: eventfd failed with tried to unpin non-Go pointerruntime: sudog with non-nil centersyscall inconsistent bp entersyscall inconsistent sp gfput: bad status (not Gdead)LockOSThread nesting overflowsemacquire not on the G stackruntime: split stack overflowstring concatenation too longinvalid function symbol tabletrace: reading after shutdownruntime: traceback stuck. pc=tried to trace dead goroutineruntime: impossible type kindMon, 02 Jan 2006 15:04:05 MSTMAUTRIX_LOG_SENSITIVE_CONTENT.well-known response not JSONFI.MAU.GOMUKS.THUMBNAIL_ERRORFI.MAU.GOMUKS.REQUEST_EXPIREDwebp encoding not implementedFailed to open cache file: %vfailed to parse HEIC EXIF: %wfailed to create temp file %wfailed to open cache file: %wFailed to parse magick outputfailed to stat cache file: %wFailed to unmarshal FCM tokenFailed to create push requestFailed to create flate writerFailed to import session dataFinished importing key backupFailed to set room avatar: %vunrecognized escape character<span class="spoiler-reason">failed to get space edges: %wfailed to mark room as DM: %wCreating Olm account instanceUpdated push rules from fetchfailed to save next_batch: %wfailed to append timeline: %w[MALFORMED ROOM TOPIC EVENT] failed to sign public key: %wfailed to sign own device: %wdist/assets/emoji-BFsrtIv3.jsdist/assets/index-BZ-hXbet.jsio: read/write on closed pipehttp: '=' not found in cookieMon, 02 Jan 2006 15:04:05 GMThttp: idle connection timeoutMon, 02-Jan-2006 15:04:05 MSTHTTP/1.1 %d %s: %s%s%d %s: %shttp: panic serving %v: %v
│ │ │ -/cpu/classes/idle:cpu-seconds/cpu/classes/user:cpu-seconds/gc/heap/allocs-by-size:bytes/gc/stack/starting-size:bytesgc done but gcphase != _GCoffruntime: marking free object scanObject of a noscan objectaddspecial on invalid pointerruntime: summary max pages = runtime: levelShift[level] = doRecordGoroutineProfile gp1=runtime: eventfd failed with tried to unpin non-Go pointerruntime: sudog with non-nil centersyscall inconsistent bp entersyscall inconsistent sp gfput: bad status (not Gdead)LockOSThread nesting overflowsemacquire not on the G stackruntime: split stack overflowstring concatenation too longinvalid function symbol tabletrace: reading after shutdownruntime: traceback stuck. pc=tried to trace dead goroutineruntime: impossible type kindMon, 02 Jan 2006 15:04:05 MSTMAUTRIX_LOG_SENSITIVE_CONTENT.well-known response not JSONFI.MAU.GOMUKS.THUMBNAIL_ERRORFI.MAU.GOMUKS.REQUEST_EXPIREDwebp encoding not implementedFailed to open cache file: %vfailed to parse HEIC EXIF: %wfailed to create temp file %wfailed to open cache file: %wFailed to parse magick outputfailed to stat cache file: %wFailed to unmarshal FCM tokenFailed to create push requestFailed to create flate writerFailed to import session dataFinished importing key backupFailed to set room avatar: %vunrecognized escape character<span class="spoiler-reason">failed to get space edges: %wfailed to mark room as DM: %wCreating Olm account instanceUpdated push rules from fetchfailed to save next_batch: %wfailed to append timeline: %w[MALFORMED ROOM TOPIC EVENT] failed to sign public key: %wfailed to sign own device: %wdist/assets/emoji-BFsrtIv3.jsdist/assets/index-TgWZIzs7.jsio: read/write on closed pipehttp: '=' not found in cookieMon, 02 Jan 2006 15:04:05 GMThttp: idle connection timeoutMon, 02-Jan-2006 15:04:05 MSTHTTP/1.1 %d %s: %s%s%d %s: %shttp: panic serving %v: %v
│ │ │  %sNon-Authoritative InformationProxy Authentication RequiredUnavailable For Legal Reasonsdup idle pconn %p in freelistexec: Wait was already calledreflect: Key of non-map type reflect: In of non-func type  cannot be converted to type jsontext: invalid nil Decodertoo many open files in systemnumerical result out of rangemachine is not on the networkprotocol family not supportedoperation already in progressno XENIX semaphores availableTime.UnmarshalBinary: no data45474735088646411895751953125bufio.Scanner: token too longmismatched local address typeunknown IP protocol specifiedunknown certificate authorityhash function unavailable: %vtls: too many ignored recordstls: invalid outer extensionstls: invalid NextProtos valuetls: invalid server key sharetls: invalid client key sharetls: unsupported key exchangetls: invalid session encodingtls: unknown session encodingwrite on uninitialized bufferhttp2: client conn not usableinternal error: took too muchframe_pushpromise_zero_streamframe_pushpromise_pad_too_bigio.element.functional_memberscom.beeper.disappearing_timerorg.matrix.msc3381.poll.start.m.rule.contains_display_namefailed to write fin frame: %wfailed to write frame payload2006-01-02T15:04:05.999Z07:00alias value must not be emptywhile parsing a block mappingwhile parsing a flow sequenceunexpected low surrogate areacannot decode %s `%s` as a %swhile increasing indent leveldid not find the expected '>'did not find expected tag URIwhile scanning a block scalarwhile parsing a quoted scalarwhile scanning a plain scalarmime: invalid media parameterapplication/vnd.ms-powerpointsession has unknown algorithmfailed to sign master key: %wdecrypting prekey olm messageFailed to decrypt olm messageQuery keys failure for serverFailed to get devices of userUser has no devices, skippingCreating missing olm sessionsdidn't get any devices for %s($1, $%d, $%d, $%d, $%d, $%d)webpDecodeRGBA: bad argumentswebpEncodeGray: bad argumentswebpEncodeRGBA: bad argumentswebpEncodeLosslessRGB: failedapplication/x-gzip-compressedapplication/x-bytecode.pythonapplication/vnd.cyclonedx+xmlapplication/vnd.apple.mpegurlapplication/x-shockwave-flashapplication/vnd.ms-fontobjectimage/x-portable-arbitrarymapfailed to decode SHA-256 hashgif: unknown extension 0x%.2xluma/chroma subsampling ratioHuffman table has zero lengthrepeated component identifierbad spectral selection boundscrypto/aes: invalid key size internal error: block too biginternal error: remaining < 1Mark the current room as a DM2006-01-02 15:04:05.9999999992006-01-02T15:04:05.999999999argument must be BLOB or TEXTInvalid _busy_timeout: %v: %vPRAGMA wal_autocheckpoint = 0logical-pathname-translationsmake-dispatch-macro-characterpprint-exit-if-list-exhaustedbool-vector-count-consecutivecompare-window-configurationsdefine-coding-system-internaldelete-other-windows-internalget-char-property-and-overlayget-unicode-property-internalinternal-make-var-non-specialinternal-merge-in-global-facemsdos-remember-default-colorsprevious-char-property-changeput-unicode-property-internalunhandled-file-name-directoryapplication/x-ruby-templating\b(import|invoke)\b( [^\s#]+)(?<!\$)(\$)([a-zA-Z_][\w\.]*)~/(\\\\|\\/|[^/\n])*/[gimsu]*Encoding::GlobalLexerRegistryMetamodel::AttributeContainerTelemetry::Instrument::Threadprotect-or-queue-on-recursioncolon-pair-attribute-keyvalue-//ietf//dtd html 3.2 final//-//w3c//dtd html 3.2s draft//ms-lockscreencomponent-configms-settings-displays-topologycould not find default key IDillegal array schema in unionillegal array schema in arrayarray schema has extra fieldsunion schema has extra fieldshttp2: client connection lostinvalid character class rangex509: cannot parse dnsName %qx509: unsupported time formatx509: cannot parse URI %q: %sx509: malformed serial numbercrypto/des: invalid key size crypto/rc4: invalid key size invalid encapsulated key sizeaccess-control-expose-headersaccess-control-request-method13-megolm-session-sharing.sql17-decrypted-olm-messages.sql21-megolm-history-sharing.sqlUse m.direct for direct chatsccitt: unsupported sub-formatlzw: litWidth %d out of rangevp8l: invalid LZ77 parametersinvalid characters between </expected target name after <?expected element name after <invalid P256 element encodingcrypto/rsa: |p - q| too smallinteger not minimally-encodedzero length OBJECT IDENTIFIER20060102150405.999999999Z0700FIPS 140-3 self-test failed: FIPS 140-3 self-test passed: Major type is: %d in map2JsonGrapheme_Cluster_Break=ExtendWord_Break=Regional_IndicatorLeadingAnchor_LeftToRight_EndLeadingAnchor_RightToLeft_EndFixedDistanceChar_LeftToRightFixedDistanceSets_LeftToRightregexp/syntax: internal errorcapture number cannot be zero%sBM Pattern: %s
│ │ │  %sPositive: Already up to date (%d >= %d)
│ │ │  called entry on non-entry nodelooking for beginning of valueerrSymlink is not user-visibleruntime.AddCleanup: ptr is nilassignment to entry in nil mapSIGUSR1: user-defined signal 1SIGUSR2: user-defined signal 2SIGVTALRM: virtual alarm clockSIGPROF: profiling alarm clockruntime: bad g in cgocallback
│ │ │   (types from different scopes)failed to get system page sizeruntime: found in object at *( in prepareForSweep; sweepgen   is reachable from finalizer
[...]
│ │ │ @@ -108790,15 +108790,15 @@
│ │ │  InternalFieldOptions
│ │ │  .pb.InternalFieldOptionsCpp:R
│ │ │  internal_field_options
│ │ │  .proto2.FieldOptions
│ │ │  .pb.InternalFieldOptionsb
│ │ │  editionsp
│ │ │  go:buildid
│ │ │ + Go build ID: "eJkKNHRNz5TKaXR6mHkV/tDPdmgE63FK36pliWfSn/FbajQkLnrmRvtEtgocx4/HJIkNk6FZjK5DU-DQwMr"
│ │ │ - Go build ID: "198MovVgqrNvG95hCrPg/tDPdmgE63FK36pliWfSn/FbajQkLnrmRvtEtgocx4/pEywycGupOoTASFOGijQ"
│ │ │  runtime.scheduleTimeoutEvent
│ │ │  runtime.clearTimeoutEvent
│ │ │  runtime.resetMemoryDataView
│ │ │  runtime.wasmWrite
│ │ │  runtime.getRandomData
│ │ │  runtime.nanotime1
│ │ │  runtime.wasmExit
│ │ │ @@ -159132,15 +159132,15 @@
│ │ │  UUUUUUUUUUUUUUUUj
│ │ │  AAAAAAAAAA
│ │ │  U        U       U       U       U       U       U       %
│ │ │  TKUUUUUUU
│ │ │  KUUUUUUSUUUUUUUU
│ │ │  go1.27.4
│ │ │  )v0.2612.0
│ │ │ +2026-12-21T10:54:28+00:00
│ │ │ -2026-12-17T09:49:27+00:00
│ │ │  (*+,-./0123<FGPVZdmnopqrstxy
│ │ │  Xtracebacklabels=0,x509sslcertoverrideplatform=0
│ │ │  tncarknaravatadbdehbcolbnlsbpamcravc tvcCSBEcsdftaefxtmfdnofmgpfravfpsagdicgfylgravgxmdhdaehaehhxtmhlgvhmpvhtsujnrekxrekraclacolgatlpxamatemtromxromemandbpo2/SOBUSGSOPGESABFTSJFEDGHTAMTDBCCLBC FFC2FFCRLOCLAPCGISDTDBECLBERAVHHSTLGREMRAVMTLCPtsopperpxibsTATS GVSXMDVaehvxtmvGROVRAVV
│ │ │  path     go.mau.fi/gomuks/cmd/wasmuks
│ │ │  mod      go.mau.fi/gomuks        (devel)
│ │ │  dep      filippo.io/edwards25519 v1.2.0  h1:crnVqOiS4jqYleHd9vaKZ+HKtHfllngJIiOpNpoJsjo=
│ │ │  dep      github.com/SherClockHolmes/webpush-go   v1.4.0  h1:ocnzNKWN23T9nvHi6IfyrQjkIc0oJWv1B1pULsf9i3s=
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -11546,15 +11546,15 @@
│ │ │    0x00def170 4556454e 545d2066 61696c65 6420746f EVENT] failed to
│ │ │    0x00def180 20736967 6e207075 626c6963 206b6579  sign public key
│ │ │    0x00def190 3a202577 6661696c 65642074 6f207369 : %wfailed to si
│ │ │    0x00def1a0 676e206f 776e2064 65766963 653a2025 gn own device: %
│ │ │    0x00def1b0 77646973 742f6173 73657473 2f656d6f wdist/assets/emo
│ │ │    0x00def1c0 6a692d42 46737274 4976332e 6a736469 ji-BFsrtIv3.jsdi
│ │ │    0x00def1d0 73742f61 73736574 732f696e 6465782d st/assets/index-
│ │ │ +  0x00def1e0 425a2d68 58626574 2e6a7369 6f3a2072 BZ-hXbet.jsio: r
│ │ │ -  0x00def1e0 5467575a 497a7337 2e6a7369 6f3a2072 TgWZIzs7.jsio: r
│ │ │    0x00def1f0 6561642f 77726974 65206f6e 20636c6f ead/write on clo
│ │ │    0x00def200 73656420 70697065 68747470 3a20273d sed pipehttp: '=
│ │ │    0x00def210 27206e6f 7420666f 756e6420 696e2063 ' not found in c
│ │ │    0x00def220 6f6f6b69 654d6f6e 2c203032 204a616e ookieMon, 02 Jan
│ │ │    0x00def230 20323030 36203135 3a30343a 30352047  2006 15:04:05 G
│ │ │    0x00def240 4d546874 74703a20 69646c65 20636f6e MThttp: idle con
│ │ │    0x00def250 6e656374 696f6e20 74696d65 6f75744d nection timeoutM
│ │ │ @@ -11976,19 +11976,19 @@
[...]
```
### Notify maintainers

@katjakwast @thetayloredman

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605450
