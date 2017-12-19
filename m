From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/38] LTS Haskell 10.0
Date: Tue, 19 Dec 2017 16:29:13 +0000
Message-ID: <32854.patch.c13330c1604d@nixpkgs.nixlore.dev>
In-Reply-To: <32854@nixpkgs.nixlore.dev>
References: <32854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32854/commits/c13330c1604d416997361ccaba16aceae40c7c63
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix.yaml            | 1396 +++++++++--------
 1 file changed, 767 insertions(+), 629 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 4a7677bc24ea..21b2c95164d9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -1,35 +1,36 @@
 # pkgs/development/haskell-modules/configuration-hackage2nix.yaml
 
-compiler: ghc-8.0.2
+compiler: ghc-8.2.2
 
 core-packages:
-  - array-0.5.1.1
-  - base-4.9.1.0
-  - binary-0.8.3.0
-  - bytestring-0.10.8.1
-  - Cabal-1.24.2.0
-  - containers-0.5.7.1
-  - deepseq-1.4.2.0
-  - directory-1.3.0.0
-  - filepath-1.4.1.1
-  - ghc-8.0.2
-  - ghc-boot-8.0.2
-  - ghc-boot-th-8.0.2
-  - ghci-8.0.2
-  - ghc-prim-0.5.0.0
-  - haskeline-0.7.3.0
-  - hoopl-3.10.2.1
+  - array-0.5.2.0
+  - base-4.10.1.0
+  - binary-0.8.5.1
+  - bytestring-0.10.8.2
+  - Cabal-2.0.1.0
+  - containers-0.5.10.2
+  - deepseq-1.4.3.0
+  - directory-1.3.0.2
+  - filepath-1.4.1.2
+  - ghc-8.2.2
+  - ghc-boot-8.2.2
+  - ghc-boot-th-8.2.2
+  - ghc-compact-0.1.0.0
+  - ghc-prim-0.5.1.1
+  - ghci-8.2.2
+  - haskeline-0.7.4.0
+  - hoopl-3.10.2.2
   - hpc-0.6.0.3
-  - integer-gmp-1.0.0.1
+  - integer-gmp-1.0.1.0
   - pretty-1.1.3.3
-  - process-1.4.3.0
+  - process-1.6.1.0
   - rts-1.0
-  - template-haskell-2.11.1.0
-  - terminfo-0.4.0.2
-  - time-1.6.0.1
+  - template-haskell-2.12.0.0
+  - terminfo-0.4.1.0
+  - time-1.8.0.2
   - transformers-0.5.2.0
-  - unix-2.7.2.1
-  - xhtml-3000.2.1
+  - unix-2.7.2.2
+  - xhtml-3000.2.2
 
   # Hack: The following package is a core package of GHCJS. If we don't declare
   # it, then hackage2nix will generate a Hackage database where all dependants
@@ -37,156 +38,170 @@ core-packages:
   - ghcjs-base-0
 
 default-package-overrides:
-  # LTS Haskell 9.20
+  # LTS Haskell 10.0
   - abstract-deque ==0.3
   - abstract-deque-tests ==0.3
   - abstract-par ==0.3.3
-  - accelerate ==1.0.0.0
+  - accelerate ==1.1.1.0
+  - accelerate-arithmetic ==1.0
+  - accelerate-bignum ==0.1.0.0
+  - accelerate-blas ==0.1.0.1
+  - accelerate-examples ==1.1.0.0
+  - accelerate-fft ==1.1.0.0
+  - accelerate-fftw ==1.0
+  - accelerate-fourier ==1.0.0.2
+  - accelerate-io ==1.0.0.1
+  - accelerate-llvm ==1.1.0.0
+  - accelerate-llvm-native ==1.1.0.1
+  - accelerate-llvm-ptx ==1.1.0.0
+  - accelerate-utility ==1.0
   - accuerr ==0.2.0.2
   - ace ==0.6
   - action-permutations ==0.0.0.1
   - active ==0.2.0.13
-  - AC-Vector ==2.3.2
   - ad ==4.3.4
   - adjunctions ==4.3
   - adler32 ==0.1.1.0
-  - aeson ==1.1.2.0
+  - aern2-mp ==0.1.2.0
+  - aern2-real ==0.1.1.0
+  - aeson ==1.2.3.0
   - aeson-better-errors ==0.9.1.0
   - aeson-casing ==0.1.0.5
-  - aeson-compat ==0.3.6
+  - aeson-compat ==0.3.7.1
   - aeson-diff ==1.1.0.4
-  - aeson-extra ==0.4.0.0
+  - aeson-extra ==0.4.1.0
   - aeson-generic-compat ==0.0.1.0
-  - aeson-injector ==1.0.10.0
-  - aeson-lens ==0.5.0.0
+  - aeson-injector ==1.1.0.0
   - aeson-pretty ==0.8.5
   - aeson-qq ==0.8.2
   - aeson-utils ==0.3.0.2
   - Agda ==2.5.3
-  - airship ==0.6.0
+  - airship ==0.9.2
   - alarmclock ==0.4.0.3
-  - alerta ==0.1.0.5
+  - alerta ==0.1.0.6
+  - alerts ==0.1.0.0
   - alex ==3.2.3
   - algebraic-graphs ==0.0.5
   - alsa-core ==0.5.0.1
   - alsa-mixer ==0.2.0.3
   - alsa-pcm ==0.6.0.4
   - alsa-seq ==0.6.0.7
+  - alternative-vector ==0.0.0
   - alternators ==0.1.1.1
   - ALUT ==2.4.0.2
-  - amazonka ==1.4.5
-  - amazonka-apigateway ==1.4.5
-  - amazonka-application-autoscaling ==1.4.5
-  - amazonka-appstream ==1.4.5
-  - amazonka-autoscaling ==1.4.5
-  - amazonka-budgets ==1.4.5
-  - amazonka-certificatemanager ==1.4.5
-  - amazonka-cloudformation ==1.4.5
-  - amazonka-cloudfront ==1.4.5
-  - amazonka-cloudhsm ==1.4.5
-  - amazonka-cloudsearch ==1.4.5
-  - amazonka-cloudsearch-domains ==1.4.5
-  - amazonka-cloudtrail ==1.4.5
-  - amazonka-cloudwatch ==1.4.5
-  - amazonka-cloudwatch-events ==1.4.5
-  - amazonka-cloudwatch-logs ==1.4.5
-  - amazonka-codebuild ==1.4.5
-  - amazonka-codecommit ==1.4.5
-  - amazonka-codedeploy ==1.4.5
-  - amazonka-codepipeline ==1.4.5
-  - amazonka-cognito-identity ==1.4.5
-  - amazonka-cognito-idp ==1.4.5
-  - amazonka-cognito-sync ==1.4.5
-  - amazonka-config ==1.4.5
-  - amazonka-core ==1.4.5
-  - amazonka-datapipeline ==1.4.5
-  - amazonka-devicefarm ==1.4.5
-  - amazonka-directconnect ==1.4.5
-  - amazonka-discovery ==1.4.5
-  - amazonka-dms ==1.4.5
-  - amazonka-ds ==1.4.5
-  - amazonka-dynamodb ==1.4.5
-  - amazonka-dynamodb-streams ==1.4.5
-  - amazonka-ec2 ==1.4.5
-  - amazonka-ecr ==1.4.5
-  - amazonka-ecs ==1.4.5
-  - amazonka-efs ==1.4.5
-  - amazonka-elasticache ==1.4.5
-  - amazonka-elasticbeanstalk ==1.4.5
-  - amazonka-elasticsearch ==1.4.5
-  - amazonka-elastictranscoder ==1.4.5
-  - amazonka-elb ==1.4.5
-  - amazonka-elbv2 ==1.4.5
-  - amazonka-emr ==1.4.5
-  - amazonka-gamelift ==1.4.5
-  - amazonka-glacier ==1.4.5
-  - amazonka-health ==1.4.5
-  - amazonka-iam ==1.4.5
-  - amazonka-importexport ==1.4.5
-  - amazonka-inspector ==1.4.5
-  - amazonka-iot ==1.4.5
-  - amazonka-iot-dataplane ==1.4.5
-  - amazonka-kinesis ==1.4.5
-  - amazonka-kinesis-analytics ==1.4.5
-  - amazonka-kinesis-firehose ==1.4.5
-  - amazonka-kms ==1.4.5
-  - amazonka-lambda ==1.4.5
-  - amazonka-lightsail ==1.4.5
-  - amazonka-marketplace-analytics ==1.4.5
-  - amazonka-marketplace-metering ==1.4.5
-  - amazonka-ml ==1.4.5
-  - amazonka-opsworks ==1.4.5
-  - amazonka-opsworks-cm ==1.4.5
-  - amazonka-pinpoint ==1.4.5
-  - amazonka-polly ==1.4.5
-  - amazonka-rds ==1.4.5
-  - amazonka-redshift ==1.4.5
-  - amazonka-rekognition ==1.4.5
-  - amazonka-route53 ==1.4.5
-  - amazonka-route53-domains ==1.4.5
-  - amazonka-s3 ==1.4.5
-  - amazonka-s3-streaming ==0.2.0.3
-  - amazonka-sdb ==1.4.5
-  - amazonka-servicecatalog ==1.4.5
-  - amazonka-ses ==1.4.5
-  - amazonka-shield ==1.4.5
-  - amazonka-sms ==1.4.5
-  - amazonka-snowball ==1.4.5
-  - amazonka-sns ==1.4.5
-  - amazonka-sqs ==1.4.5
-  - amazonka-ssm ==1.4.5
-  - amazonka-stepfunctions ==1.4.5
-  - amazonka-storagegateway ==1.4.5
-  - amazonka-sts ==1.4.5
-  - amazonka-support ==1.4.5
-  - amazonka-swf ==1.4.5
-  - amazonka-test ==1.4.5
-  - amazonka-waf ==1.4.5
-  - amazonka-workspaces ==1.4.5
-  - amazonka-xray ==1.4.5
-  - amqp ==0.15.1
+  - amazonka ==1.5.0
+  - amazonka-apigateway ==1.5.0
+  - amazonka-application-autoscaling ==1.5.0
+  - amazonka-appstream ==1.5.0
+  - amazonka-autoscaling ==1.5.0
+  - amazonka-budgets ==1.5.0
+  - amazonka-certificatemanager ==1.5.0
+  - amazonka-cloudformation ==1.5.0
+  - amazonka-cloudfront ==1.5.0
+  - amazonka-cloudhsm ==1.5.0
+  - amazonka-cloudsearch ==1.5.0
+  - amazonka-cloudsearch-domains ==1.5.0
+  - amazonka-cloudtrail ==1.5.0
+  - amazonka-cloudwatch ==1.5.0
+  - amazonka-cloudwatch-events ==1.5.0
+  - amazonka-cloudwatch-logs ==1.5.0
+  - amazonka-codebuild ==1.5.0
+  - amazonka-codecommit ==1.5.0
+  - amazonka-codedeploy ==1.5.0
+  - amazonka-codepipeline ==1.5.0
+  - amazonka-cognito-identity ==1.5.0
+  - amazonka-cognito-idp ==1.5.0
+  - amazonka-cognito-sync ==1.5.0
+  - amazonka-config ==1.5.0
+  - amazonka-core ==1.5.0
+  - amazonka-datapipeline ==1.5.0
+  - amazonka-devicefarm ==1.5.0
+  - amazonka-directconnect ==1.5.0
+  - amazonka-discovery ==1.5.0
+  - amazonka-dms ==1.5.0
+  - amazonka-ds ==1.5.0
+  - amazonka-dynamodb ==1.5.0
+  - amazonka-dynamodb-streams ==1.5.0
+  - amazonka-ec2 ==1.5.0
+  - amazonka-ecr ==1.5.0
+  - amazonka-ecs ==1.5.0
+  - amazonka-efs ==1.5.0
+  - amazonka-elasticache ==1.5.0
+  - amazonka-elasticbeanstalk ==1.5.0
+  - amazonka-elasticsearch ==1.5.0
+  - amazonka-elastictranscoder ==1.5.0
+  - amazonka-elb ==1.5.0
+  - amazonka-elbv2 ==1.5.0
+  - amazonka-emr ==1.5.0
+  - amazonka-gamelift ==1.5.0
+  - amazonka-glacier ==1.5.0
+  - amazonka-health ==1.5.0
+  - amazonka-iam ==1.5.0
+  - amazonka-importexport ==1.5.0
+  - amazonka-inspector ==1.5.0
+  - amazonka-iot ==1.5.0
+  - amazonka-iot-dataplane ==1.5.0
+  - amazonka-kinesis ==1.5.0
+  - amazonka-kinesis-analytics ==1.5.0
+  - amazonka-kinesis-firehose ==1.5.0
+  - amazonka-kms ==1.5.0
+  - amazonka-lambda ==1.5.0
+  - amazonka-lightsail ==1.5.0
+  - amazonka-marketplace-analytics ==1.5.0
+  - amazonka-marketplace-metering ==1.5.0
+  - amazonka-ml ==1.5.0
+  - amazonka-opsworks ==1.5.0
+  - amazonka-opsworks-cm ==1.5.0
+  - amazonka-pinpoint ==1.5.0
+  - amazonka-polly ==1.5.0
+  - amazonka-rds ==1.5.0
+  - amazonka-redshift ==1.5.0
+  - amazonka-rekognition ==1.5.0
+  - amazonka-route53 ==1.5.0
+  - amazonka-route53-domains ==1.5.0
+  - amazonka-s3 ==1.5.0
+  - amazonka-sdb ==1.5.0
+  - amazonka-servicecatalog ==1.5.0
+  - amazonka-ses ==1.5.0
+  - amazonka-shield ==1.5.0
+  - amazonka-sms ==1.5.0
+  - amazonka-snowball ==1.5.0
+  - amazonka-sns ==1.5.0
+  - amazonka-sqs ==1.5.0
+  - amazonka-ssm ==1.5.0
+  - amazonka-stepfunctions ==1.5.0
+  - amazonka-storagegateway ==1.5.0
+  - amazonka-sts ==1.5.0
+  - amazonka-support ==1.5.0
+  - amazonka-swf ==1.5.0
+  - amazonka-test ==1.5.0
+  - amazonka-waf ==1.5.0
+  - amazonka-workspaces ==1.5.0
+  - amazonka-xray ==1.5.0
+  - amqp ==0.18.1
   - annotated-wl-pprint ==0.7.0
-  - anonymous-sums ==0.6.0.0
   - ansigraph ==0.3.0.4
-  - ansi-terminal ==0.6.3.1
-  - ansi-wl-pprint ==0.6.7.3
+  - ansi-terminal ==0.7.1.1
+  - ansi-wl-pprint ==0.6.8.1
   - apecs ==0.2.4.7
   - api-field-json-th ==0.1.0.2
   - appar ==0.1.4
+  - apply-refact ==0.4.1.0
   - apportionment ==0.0.0.2
   - approximate ==0.3.1
   - app-settings ==0.2.0.11
-  - arbtt ==0.9.0.13
-  - arithmoi ==0.5.0.0
+  - arithmoi ==0.6.0.0
   - array-memoize ==0.6.0
   - arrow-extras ==0.1.0.1
   - arrow-list ==0.7
-  - arrowp-qq ==0.1.1
+  - arrowp-qq ==0.2.1.1
+  - arrows ==0.4.4.1
   - asciidiagram ==1.3.3
   - ascii-progress ==0.3.3.0
   - asn1-encoding ==0.9.5
   - asn1-parse ==0.9.4
   - asn1-types ==0.3.2
+  - assert-failure ==0.1.2.2
   - astro ==0.4.2.0
   - async ==2.1.1.1
   - async-dejafu ==0.1.3.0
@@ -195,31 +210,33 @@ default-package-overrides:
   - async-refresh-tokens ==0.3.0.1
   - async-timer ==0.1.4.0
   - atom-basic ==0.2.5
-  - atom-conduit ==0.4.0.3
+  - atom-conduit ==0.5.0.1
   - atomic-primops ==0.8.1.1
   - atomic-write ==0.2.0.5
-  - attoparsec ==0.13.1.0
+  - attoparsec ==0.13.2.0
   - attoparsec-binary ==0.2
   - attoparsec-expr ==0.1.1.2
+  - attoparsec-ip ==0.0.1
   - attoparsec-iso8601 ==1.0.0.0
-  - attoparsec-time ==0.1.4
+  - attoparsec-path ==0.0.0.1
+  - attoparsec-uri ==0.0.3
   - audacity ==0.0.1.2
-  - authenticate ==1.3.3.2
+  - authenticate ==1.3.4
   - authenticate-oauth ==1.6
   - auto ==0.4.3.1
   - autoexporter ==1.1.2
   - auto-update ==0.1.4
   - avers ==0.0.17.1
-  - avers-api ==0.0.18.0
-  - avers-api-docs ==0.0.18.0
-  - avers-server ==0.0.19.0
+  - avers-api ==0.1.0
+  - avers-server ==0.1.0
   - avwx ==0.3.0.2
-  - aws ==0.16
+  - aws ==0.18
   - axiom ==0.4.6
   - b9 ==0.5.35
   - backprop ==0.0.3.0
   - bake ==0.5
   - bank-holidays-england ==0.1.0.6
+  - barrier ==0.1.1
   - base16-bytestring ==0.1.1.6
   - base32string ==0.9.1
   - base58string ==0.10.0
@@ -227,11 +244,11 @@ default-package-overrides:
   - base64-string ==0.2
   - base-compat ==0.9.3
   - basement ==0.0.4
-  - base-noprelude ==4.9.1.0
   - base-orphans ==0.6
   - base-prelude ==1.2.0.1
   - base-unicode-symbols ==0.2.2.4
-  - basic-prelude ==0.6.1.1
+  - basic-prelude ==0.7.0
+  - bbdb ==0.8
   - bcrypt ==0.0.10
   - bench ==1.0.7
   - benchpress ==0.2.2.10
@@ -239,23 +256,23 @@ default-package-overrides:
   - bento ==0.1.0
   - between ==0.11.0.0
   - bibtex ==0.1.0.6
-  - bifunctors ==5.4.2
+  - bifunctors ==5.5
   - bimap ==0.3.3
   - bimap-server ==0.1.0.1
   - binary-bits ==0.5
   - binary-conduit ==1.2.5
   - binary-ieee754 ==0.1.0.0
   - binary-list ==1.1.1.2
-  - binary-orphans ==0.1.6.0
+  - binary-orphans ==0.1.8.0
   - binary-parser ==0.5.5
   - binary-parsers ==0.2.3.0
   - binary-search ==1.0.0.3
   - binary-shared ==0.8.3
   - binary-tagged ==0.1.4.2
-  - binary-typed ==1.0
   - bindings-DSL ==1.0.24
   - bindings-GLFW ==3.1.2.3
   - bindings-libzip ==1.0.1
+  - bindings-uname ==0.1
   - bioace ==0.0.1
   - bioalign ==0.0.5
   - BiobaseNewick ==0.0.0.2
@@ -271,9 +288,14 @@ default-package-overrides:
   - bitcoin-tx ==0.13.1
   - bitcoin-types ==0.9.2
   - bits ==0.5.1
+  - bitset-word8 ==0.1.1.0
+  - bit-stream ==0.1.0.2
   - bitx-bitcoin ==0.11.0.1
   - blake2 ==0.2.0
   - blank-canvas ==0.6.1
+  - blas-carray ==0.0
+  - blas-ffi ==0.0
+  - blas-hs ==0.1.1.0
   - BlastHTTP ==1.2.1
   - blastxml ==0.3.2
   - blaze-bootstrap ==0.1.0.1
@@ -282,35 +304,33 @@ default-package-overrides:
   - blaze-markup ==0.8.0.0
   - blaze-svg ==0.3.6.1
   - blaze-textual ==0.2.1.0
-  - BlogLiterately ==0.8.4.3
-  - BlogLiterately-diagrams ==0.2.0.5
-  - bloodhound ==0.14.0.0
+  - bloodhound ==0.15.0.0
   - bloomfilter ==2.0.1.0
   - blosum ==0.1.1.4
   - bmp ==1.2.6.3
   - bno055-haskell ==0.1.0
-  - board-games ==0.1.0.6
   - boltzmann-samplers ==0.1.0.0
   - bookkeeping ==0.2.1.4
   - Boolean ==0.2.4
   - boolean-like ==0.1.1.0
-  - bool-extras ==0.4.0
   - boolsimplifier ==0.1.8
   - boomerang ==1.4.5.3
+  - bordacount ==0.1.0.0
   - both ==0.1.1.0
   - bound ==2.0.1
   - BoundedChan ==1.0.3.0
   - boundingboxes ==0.2.3
   - bower-json ==1.0.0.1
   - boxes ==0.1.4
-  - brick ==0.18
+  - brick ==0.29.1
+  - brittany ==0.9.0.0
   - broadcast-chan ==0.1.1
   - bson ==0.3.2.3
   - bson-lens ==0.1.1
   - btrfs ==0.1.2.3
   - buffer-builder ==0.2.4.4
   - buffer-pipe ==0.0
-  - bumper ==0.6.0.3
+  - butcher ==1.2.1.0
   - bv ==0.4.1
   - byteable ==0.1.1
   - bytedump ==1.0
@@ -319,22 +339,19 @@ default-package-overrides:
   - byteset ==0.1.1.0
   - bytestring-builder ==0.10.8.1.0
   - bytestring-conversion ==0.3.1
-  - bytestring-handle ==0.1.0.6
   - bytestring-lexing ==0.5.0.2
-  - bytestring-progress ==1.0.7
   - bytestring-strict-builder ==0.4.5
   - bytestring-tree-builder ==0.2.7.1
   - bytestring-trie ==0.2.4.1
+  - bzlib ==0.5.0.5
   - bzlib-conduit ==0.2.1.5
-  - c2hs ==0.28.2
-  - Cabal ==1.24.2.0
-  - cabal-dependency-licenses ==0.2.0.0
+  - c2hs ==0.28.3
+  - Cabal ==2.0.1.1
   - cabal-doctest ==1.0.4
   - cabal-file-th ==0.2.4
-  - cabal-helper ==0.7.3.0
-  - cabal-rpm ==0.11.2
+  - cabal-rpm ==0.12
+  - cabal-toolkit ==0.0.3
   - cache ==0.1.0.0
-  - cacophony ==0.10.0
   - cairo ==0.13.4.2
   - calendar-recycling ==0.0
   - call-stack ==0.1.0
@@ -344,29 +361,30 @@ default-package-overrides:
   - case-insensitive ==1.2.0.10
   - cases ==0.1.3.2
   - casing ==0.1.2.1
-  - cassava ==0.4.5.1
-  - cassava-conduit ==0.3.5.1
+  - cassava ==0.5.1.0
+  - cassava-conduit ==0.4.0.1
   - cassette ==0.1.0
+  - cast ==0.1.0.2
   - cayley-client ==0.4.1
   - cereal ==0.5.4.0
   - cereal-conduit ==0.7.3
   - cereal-text ==0.1.0.2
+  - cereal-time ==0.1.0.0
   - cereal-vector ==0.2.0.1
-  - cgi ==3001.3.0.2
   - ChannelT ==0.0.0.4
   - charset ==0.3.7.1
   - charsetdetect-ae ==1.1.0.3
   - Chart ==1.8.2
   - Chart-cairo ==1.8.2
   - Chart-diagrams ==1.8.2
-  - chart-unit ==0.4.1
+  - chart-unit ==0.5.4
   - chaselev-deque ==0.5.0.5
-  - cheapskate ==0.1.0.5
+  - chatwork ==0.1.2.0
+  - cheapskate ==0.1.1
   - cheapskate-highlight ==0.1.0.0
   - cheapskate-lucid ==0.1.0.0
   - check-email ==1.0.2
   - checkers ==0.4.9.5
-  - chell ==0.4.0.2
   - choice ==0.2.2
   - chunked-data ==0.3.0
   - cipher-aes ==0.2.11
@@ -376,61 +394,67 @@ default-package-overrides:
   - cipher-des ==0.0.6
   - cipher-rc4 ==0.1.4
   - circle-packing ==0.1.0.6
-  - clang-pure ==0.2.0.2
-  - clash-ghc ==0.7.2
-  - clash-lib ==0.7.1
-  - clash-prelude ==0.11.2
-  - clash-systemverilog ==0.7.2
-  - clash-verilog ==0.7.2
-  - clash-vhdl ==0.7.2
-  - classy-prelude ==1.2.0.1
-  - classy-prelude-conduit ==1.2.0
-  - classy-prelude-yesod ==1.2.0
+  - cisco-spark-api ==0.1.0.0
+  - clang-compilation-database ==0.1.0.0
+  - classy-prelude ==1.3.1
+  - classy-prelude-conduit ==1.3.1
+  - classy-prelude-yesod ==1.3.1
   - clay ==0.12.2
   - cli ==0.1.2
   - clientsession ==0.9.1.2
   - Clipboard ==2.3.2.0
   - clock ==0.7.2
   - clock-extras ==0.1.0.2
-  - clr-host ==0.1.0.0
-  - clr-inline ==0.1.0.0
-  - clr-marshal ==0.1.0.0
+  - clr-host ==0.2.0.1
+  - clr-inline ==0.2.0.1
+  - clr-marshal ==0.2.0.0
   - clumpiness ==0.17.0.0
   - ClustalParser ==1.2.1
-  - clustering ==0.3.1
   - cmark ==0.5.6
+  - cmark-gfm ==0.1.3
   - cmark-highlight ==0.2.0.0
   - cmark-lucid ==0.1.0.0
   - cmdargs ==0.10.18
   - code-builder ==0.1.3
+  - codec ==0.2.1
   - code-page ==0.1.3
   - codo-notation ==0.5.2
   - colorful-monoids ==0.2.1.0
+  - colorize-haskell ==1.0.1
   - colour ==2.3.4
+  - colour-accelerate ==0.2.0.0
+  - combinatorial ==0.0
   - comfort-graph ==0.0.2.1
   - commutative ==0.0.1.4
   - comonad ==5.0.2
   - comonads-fd ==4.0
   - comonad-transformers ==4.0
+  - compact ==0.1.0.1
   - compactmap ==0.1.4.2.1
   - compensated ==0.7.2
+  - compiler-warnings ==0.1.0
   - composable-associations ==0.1.0.0
   - composable-associations-aeson ==0.1.0.0
   - composition ==1.0.2.1
   - composition-extra ==2.0.0
   - concise ==0.1.0.0
-  - concurrency ==1.1.2.1
-  - concurrent-output ==1.9.2
+  - concurrency ==1.2.3.0
+  - concurrent-extra ==0.7.0.11
+  - concurrent-output ==1.10.1
   - concurrent-split ==0.0.1
   - concurrent-supply ==0.1.8
+  - cond ==0.4.1.1
   - conduit ==1.2.12.1
+  - conduit-algorithms ==0.0.6.1
   - conduit-combinators ==1.1.2
   - conduit-connection ==0.1.0.3
-  - conduit-extra ==1.1.17
+  - conduit-extra ==1.2.2
   - conduit-iconv ==0.1.1.2
   - conduit-parse ==0.1.2.2
+  - conduit-throttle ==0.3.0.0
   - ConfigFile ==1.1.4
-  - configuration-tools ==0.2.15
+  - config-ini ==0.2.1.1
+  - configuration-tools ==0.3.0
   - configurator ==0.3.0.0
   - configurator-export ==0.1.0.1
   - connection ==0.2.8
@@ -448,6 +472,7 @@ default-package-overrides:
   - convertible ==1.1.1.0
   - cookie ==0.4.3
   - countable ==1.0
+  - country ==0.1.4
   - courier ==0.1.1.5
   - cpphs ==1.20.8
   - cprng-aes ==0.6.1
@@ -455,8 +480,9 @@ default-package-overrides:
   - cpuinfo ==0.1.0.1
   - cql ==3.1.1
   - cql-io ==0.16.0
-  - criterion ==1.1.4.0
-  - cron ==0.5.0
+  - crackNum ==1.9
+  - criterion ==1.2.6.0
+  - cron ==0.6.1
   - crypto-api ==0.13.2
   - crypto-api-tests ==0.3
   - cryptocipher ==0.6.2
@@ -464,15 +490,16 @@ default-package-overrides:
   - crypto-cipher-types ==0.0.9
   - crypto-enigma ==0.0.2.9
   - cryptohash ==0.11.9
-  - cryptohash-conduit ==0.1.1
   - cryptohash-cryptoapi ==0.1.4
   - cryptohash-md5 ==0.11.100.1
   - cryptohash-sha1 ==0.11.100.1
   - cryptohash-sha256 ==0.11.101.0
   - cryptohash-sha512 ==0.11.100.1
-  - cryptonite ==0.23
+  - cryptonite ==0.24
   - cryptonite-conduit ==0.2.2
   - cryptonite-openssl ==0.6
+  - crypto-numbers ==0.2.7
+  - crypto-pubkey ==0.2.8
   - crypto-pubkey-types ==0.4.3
   - crypto-random ==0.0.9
   - crypto-random-api ==0.2.0
@@ -482,13 +509,19 @@ default-package-overrides:
   - css-text ==0.1.2.2
   - csv ==0.1.2
   - csv-conduit ==0.6.7
-  - ctrie ==0.1.1.0
+  - ctrie ==0.2
   - cubicbezier ==0.6.0.4
   - cubicspline ==0.1.2
-  - cue-sheet ==0.1.1
+  - cublas ==0.4.0.0
+  - cuda ==0.9.0.0
+  - cue-sheet ==1.0.0
+  - cufft ==0.8.0.0
   - curl ==1.3.8
+  - currencies ==0.1.1.1
+  - cusolver ==0.1.0.0
+  - cusparse ==0.1.0.0
   - cutter ==0.0
-  - darcs ==2.12.5
+  - czipwith ==1.0.0.0
   - data-accessor ==0.2.2.7
   - data-accessor-mtl ==0.2.0.4
   - data-accessor-template ==0.2.1.14
@@ -503,12 +536,12 @@ default-package-overrides:
   - data-default-instances-containers ==0.0.1
   - data-default-instances-dlist ==0.0.1
   - data-default-instances-old-locale ==0.0.1
-  - data-diverse ==0.8.1.0
-  - data-diverse-lens ==0.1.1.0
+  - data-diverse ==2.0.0.0
+  - data-diverse-lens ==1.0.0.1
   - data-dword ==0.3.1.1
   - data-endian ==0.1.1
-  - data-fix ==0.0.7
-  - data-has ==0.2.1.0
+  - data-fix ==0.2.0
+  - data-has ==0.3.0.0
   - data-hash ==0.2.0.1
   - data-inttrie ==0.1.2
   - data-lens-light ==0.1.2.2
@@ -519,34 +552,43 @@ default-package-overrides:
   - data-ref ==0.0.1.1
   - data-reify ==0.6.1
   - data-serializer ==0.3.2
+  - datasets ==0.2.5
   - data-textual ==0.3.0.2
+  - data-tree-print ==0.1.0.0
   - dataurl ==0.1.0.0
   - DAV ==1.3.1
   - dawg-ord ==0.5.1.0
+  - dbcleaner ==0.1.3
   - dbus ==0.10.13
   - debian-build ==0.10.1.0
+  - debug ==0.0.2
   - Decimal ==0.4.2
   - declarative ==0.5.1
   - deepseq-generics ==0.2.0.0
-  - dejafu ==0.7.3.0
+  - dejafu ==0.9.1.2
   - dependent-map ==0.2.4.0
   - dependent-sum ==0.4
+  - dependent-sum-template ==0.0.0.6
+  - deque ==0.2
   - derive ==2.6.3
   - deriving-compat ==0.3.6
   - descriptive ==0.9.4
+  - dhall ==1.8.2
+  - dhall-bash ==1.0.6
+  - dhall-json ==1.0.9
+  - dhall-nix ==1.0.9
+  - dhall-text ==1.0.4
   - diagrams ==1.4
   - diagrams-builder ==0.8.0.1
   - diagrams-cairo ==1.4
   - diagrams-canvas ==1.4
   - diagrams-contrib ==1.4.1
   - diagrams-core ==1.4.0.1
-  - diagrams-gtk ==1.4
-  - diagrams-html5 ==1.4
   - diagrams-lib ==1.4.1.2
   - diagrams-postscript ==1.4
-  - diagrams-rasterific ==1.4
   - diagrams-solve ==0.1.1
   - diagrams-svg ==1.4.1.1
+  - dice ==0.1
   - dictionaries ==0.2.0.3
   - Diff ==0.3.4
   - diff3 ==0.3.0
@@ -554,16 +596,17 @@ default-package-overrides:
   - digits ==0.3.1
   - dimensional ==1.0.1.3
   - directory-tree ==0.12.1
+  - direct-rocksdb ==0.0.3
   - direct-sqlite ==2.3.21
-  - discord-gateway ==0.2.2
-  - discord-hs ==0.4.2
-  - discord-rest ==0.2.2
-  - discord-types ==0.2.2
   - discount ==0.1.1
+  - discrimination ==0.3
   - disk-free-space ==0.1.0.1
   - disposable ==0.2.0.4
   - distance ==0.1.0.0
   - distributed-closure ==0.3.4.0
+  - distributed-process ==0.7.3
+  - distributed-process-simplelocalnet ==0.2.4
+  - distributed-process-tests ==0.4.11
   - distributed-static ==0.3.8
   - distribution ==1.1.1.0
   - distributive ==0.5.3
@@ -573,18 +616,18 @@ default-package-overrides:
   - dlist ==0.8.0.3
   - dlist-instances ==0.1.1.1
   - dlist-nonempty ==0.1.1
-  - dmenu ==0.3.1.1
-  - dmenu-pkill ==0.1.0.1
-  - dmenu-pmount ==0.1.0.1
-  - dmenu-search ==0.1.0.1
-  - dns ==2.0.13
+  - dns ==3.0.0
+  - docker ==0.4.1.1
+  - docker-build-cacher ==1.8.2
   - dockerfile ==0.1.0.1
   - docopt ==0.7.0.5
-  - doctemplates ==0.1.0.2
-  - doctest ==0.11.4
+  - doctemplates ==0.2.1
+  - doctest ==0.13.0
   - doctest-discover ==0.1.0.7
+  - doctest-driver-gen ==0.1.0.1
   - do-list ==1.0.1
-  - dotenv ==0.3.4.0
+  - dom-parser ==3.0.0
+  - dotenv ==0.5.1.1
   - dotnet-timespan ==0.0.1.0
   - double-conversion ==2.0.2.0
   - download ==0.3.2.6
@@ -592,11 +635,12 @@ default-package-overrides:
   - drawille ==0.1.2.0
   - DRBG ==0.5.5
   - drifter ==0.2.3
-  - drifter-postgresql ==0.1.0
+  - drifter-postgresql ==0.2.0
   - dsp ==0.2.4
   - dual-tree ==0.2.1
+  - dublincore-xml-conduit ==0.1.0.2
   - dvorak ==0.1.0.0
-  - dynamic-state ==0.2.2.0
+  - dynamic-state ==0.3
   - dyre ==0.8.12
   - Earley ==0.12.0.1
   - easy-file ==0.2.1
@@ -610,29 +654,25 @@ default-package-overrides:
   - edit-distance-vector ==1.0.0.4
   - editor-open ==0.6.0.0
   - effect-handlers ==0.1.0.8
-  - effin ==0.3.0.3
-  - either ==4.4.1.1
+  - either ==4.5
   - either-unwrap ==1.1
   - ekg ==0.4.0.14
+  - ekg-cloudwatch ==0.0.1.6
   - ekg-core ==0.1.1.3
   - ekg-json ==0.1.0.6
   - ekg-statsd ==0.2.2.0
   - ekg-wai ==0.1.0.2
   - elerea ==2.9.0
-  - elm-bridge ==0.4.1
+  - eliminators ==0.3
   - elm-core-sources ==1.0.0
   - elm-export ==0.6.0.1
   - elm-export-persistent ==0.1.2
   - emailaddress ==0.2.0.0
   - email-validate ==2.3.2
   - enclosed-exceptions ==1.0.2
-  - encoding-io ==0.0.1
-  - engine-io ==1.2.17
-  - engine-io-wai ==1.0.7
-  - EntrezHTTP ==1.0.3
+  - EntrezHTTP ==1.0.4
   - entropy ==0.3.8
   - enummapset ==0.5.2.1
-  - enummapset-th ==0.6.1.1
   - enumset ==0.0.4
   - envelope ==0.2.2.0
   - envparse ==0.4
@@ -643,22 +683,27 @@ default-package-overrides:
   - equivalence ==0.3.2
   - erf ==2.0.0.0
   - errors ==2.2.2
+  - errors-ext ==0.4.1
+  - error-util ==0.0.1.2
   - ersatz ==0.4.1
   - esqueleto ==2.5.3
-  - etc ==0.2.0.0
   - etcd ==1.0.5
   - ether ==0.5.1.0
-  - euphoria ==0.8.0.0
   - event ==0.1.4
-  - eventful-core ==0.1.3
-  - eventful-dynamodb ==0.1.3
-  - eventful-memory ==0.1.3
-  - eventful-postgresql ==0.1.3
-  - eventful-sql-common ==0.1.3
-  - eventful-sqlite ==0.1.3
-  - eventful-test-helpers ==0.1.3
+  - eventful-core ==0.2.0
+  - eventful-dynamodb ==0.2.0
+  - eventful-memory ==0.2.0
+  - eventful-postgresql ==0.2.0
+  - eventful-sql-common ==0.2.0
+  - eventful-sqlite ==0.2.0
+  - eventful-test-helpers ==0.2.0
   - event-list ==0.1.1.3
+  - eventsource-api ==1.1.1
+  - eventsource-geteventstore-store ==1.0.4
+  - eventsource-store-specs ==1.0.1
+  - eventsource-stub-store ==1.0.2
   - eventstore ==0.15.0.2
+  - every ==0.0.1
   - exact-combinatorics ==0.2.0.8
   - exact-pi ==0.4.1.2
   - exceptional ==0.3.0.0
@@ -671,12 +716,12 @@ default-package-overrides:
   - expiring-cache-map ==0.0.6.1
   - explicit-exception ==0.1.9
   - exp-pairs ==0.1.5.2
-  - extensible ==0.4.6
-  - extensible-effects ==1.11.1.0
+  - extensible ==0.4.7
+  - extensible-effects ==2.1.0.0
   - extensible-exceptions ==0.1.1.4
-  - extra ==1.5.3
+  - extra ==1.6.2
   - extractable-singleton ==0.0.1
-  - extract-dependencies ==0.2.0.1
+  - extrapolate ==0.3.0
   - fail ==4.9.0.0
   - farmhash ==0.1.0.5
   - fasta ==0.10.4.2
@@ -688,44 +733,45 @@ default-package-overrides:
   - fclabels ==2.0.3.2
   - fdo-notify ==0.3.1
   - feature-flags ==0.1.0.1
-  - fedora-haskell-tools ==0.3
-  - feed ==0.3.12.0
+  - fedora-haskell-tools ==0.4
+  - feed ==1.0.0.0
   - FenwickTree ==0.1.2.1
   - fft ==0.1.8.6
-  - fgl ==5.5.3.1
-  - fgl-arbitrary ==0.2.0.3
+  - fgl ==5.5.4.0
   - filecache ==0.2.9
-  - file-embed ==0.0.10
+  - file-embed ==0.0.10.1
   - filelock ==0.1.1.2
   - filemanip ==0.3.6.3
   - file-modules ==0.1.2.4
   - fileplow ==0.1.0.0
   - filter-logger ==0.6.0.0
+  - FindBin ==0.0.5
   - find-clumpiness ==0.2.3.1
   - fingertree ==0.1.3.1
   - fingertree-psqueue ==0.3
   - finite-typelits ==0.1.3.0
+  - fitspec ==0.4.4
   - fixed ==0.2.1.1
   - fixed-length ==0.2
-  - fixed-vector ==0.9.0.0
-  - fixed-vector-hetero ==0.3.1.2
+  - fixed-vector ==1.0.0.0
+  - fixed-vector-hetero ==0.4.0.0
   - flac ==0.1.2
   - flac-picture ==0.1.1
   - flat ==0.3
   - flat-mcmc ==1.5.0
   - flexible-defaults ==0.0.1.2
+  - FloatingHex ==0.4
   - floatshow ==0.2.4
-  - flock ==0.3.1.8
   - flow ==1.0.9
   - fmlist ==0.9
-  - fmt ==0.3.0.0
+  - fmt ==0.5.0.0
   - fn ==0.3.0.2
   - focus ==0.1.5.2
   - fold-debounce ==0.2.0.6
   - fold-debounce-conduit ==0.1.0.5
-  - foldl ==1.2.5
-  - foldl-statistics ==0.1.4.6
+  - foldl ==1.3.5
   - folds ==0.7.4
+  - follow-file ==0.0.2
   - FontyFruity ==0.5.3.3
   - force-layout ==0.4.0.6
   - foreign-store ==0.2
@@ -734,42 +780,68 @@ default-package-overrides:
   - format-numbers ==0.1.0.0
   - formatting ==6.2.5
   - foundation ==0.0.17
-  - Frames ==0.1.9
+  - FPretty ==1.1
+  - Frames ==0.3.0.2
   - free ==4.12.4
   - freenect ==1.2.1
-  - freer ==0.2.4.1
-  - freer-effects ==0.3.0.1
+  - freer-simple ==1.0.0.0
   - freetype2 ==0.1.2
   - free-vl ==0.1.4
+  - friday ==0.2.3.1
   - friendly-time ==0.4.1
   - frisby ==0.2.1
   - from-sum ==0.2.1.0
   - frontmatter ==0.1.0.2
   - fsnotify ==0.2.1.1
   - fsnotify-conduit ==0.1.0.0
+  - fswatch ==0.1.0.2
   - funcmp ==1.8
   - functor-classes-compat ==1
   - fuzzcheck ==0.1.1
-  - fuzzy ==0.1.0.0
+  - fuzzyset ==0.1.0.2
   - gauge ==0.1.3
   - gd ==3000.7.3
+  - gdax ==0.6.0.0
   - Genbank ==1.0.3
   - general-games ==1.0.5
   - generic-aeson ==0.2.0.9
-  - generic-deriving ==1.11.2
-  - generic-random ==0.5.0.0
+  - generic-arbitrary ==0.1.0
+  - generic-deriving ==1.12
+  - generic-lens ==0.5.0.0
+  - GenericPretty ==1.2.1
+  - generic-random ==1.0.0.0
   - generics-eot ==0.2.1.1
   - generics-sop ==0.3.1.0
   - generics-sop-lens ==0.1.2.1
   - generic-xmlpickler ==0.1.0.5
   - geniplate-mirror ==0.7.5
+  - genvalidity ==0.4.0.2
+  - genvalidity-aeson ==0.1.0.0
+  - genvalidity-bytestring ==0.1.0.0
+  - genvalidity-containers ==0.3.0.0
+  - genvalidity-hspec ==0.5.0.0
+  - genvalidity-hspec-aeson ==0.1.0.1
+  - genvalidity-hspec-binary ==0.1.0.0
+  - genvalidity-hspec-cereal ==0.1.0.0
+  - genvalidity-hspec-hashable ==0.1.0.0
+  - genvalidity-path ==0.2.0.2
+  - genvalidity-property ==0.1.0.0
+  - genvalidity-scientific ==0.1.0.0
+  - genvalidity-text ==0.4.0.0
+  - genvalidity-time ==0.1.0.0
+  - genvalidity-unordered-containers ==0.1.0.0
+  - genvalidity-uuid ==0.0.0.0
+  - genvalidity-vector ==0.1.0.0
   - getopt-generics ==0.13.0.1
-  - ghc-events ==0.6.0
+  - ghc-compact ==0.1.0.0
+  - ghc-core ==0.5.6
+  - ghc-events ==0.7.0
   - ghc-exactprint ==0.5.5.0
-  - ghc-heap-view ==0.5.10
   - ghcid ==0.6.8
   - ghcjs-base-stub ==0.1.0.4
   - ghcjs-codemirror ==0.0.0.1
+  - ghcjs-dom ==0.9.2.0
+  - ghcjs-dom-jsaddle ==0.9.2.0
   - ghcjs-perch ==0.3.3.2
   - ghc-paths ==0.1.0.9
   - ghc-prof ==1.4.0.4
@@ -777,26 +849,18 @@ default-package-overrides:
   - ghc-tcplugins-extra ==0.2.1
   - ghc-typelits-extra ==0.2.3
   - ghc-typelits-knownnat ==0.3.1
-  - ghc-typelits-natnormalise ==0.5.4
+  - ghc-typelits-natnormalise ==0.5.7
+  - ghost-buster ==0.1.1.0
   - gi-atk ==2.0.14
   - gi-cairo ==1.0.14
-  - gi-gdk ==3.0.14
-  - gi-gdkpixbuf ==2.0.14
-  - gi-gio ==2.0.14
   - gi-glib ==2.0.15
   - gi-gobject ==2.0.15
-  - gi-gtk ==3.0.18
-  - gi-gtk-hs ==0.3.5.0
-  - gi-gtksource ==3.0.15
-  - gi-javascriptcore ==3.0.14
-  - ginger ==0.5.3.0
-  - gio ==0.13.4.0
-  - gi-pango ==1.0.15
+  - gi-javascriptcore ==4.0.14
+  - ginger ==0.7.3.0
   - giphy-api ==0.5.2.0
-  - gi-soup ==2.4.14
   - git ==0.2.1
-  - github ==0.16.0
-  - github-release ==1.0.7
+  - github ==0.18
+  - github-release ==1.1.0
   - github-types ==0.2.1
   - github-webhook-handler ==0.0.8
   - github-webhook-handler-snap ==0.0.7
@@ -804,25 +868,26 @@ default-package-overrides:
   - gitlib-libgit2 ==3.1.1
   - gitlib-test ==3.1.0.3
   - gitrev ==1.3.1
-  - gitson ==0.5.2
-  - gi-webkit ==3.0.14
   - gl ==0.8.0
   - glabrous ==0.3.4
   - glaze ==0.3.0.1
   - glazier ==0.11.0.1
   - glazier-pipes ==0.1.5.1
-  - glazier-react ==0.6.0.0
-  - glazier-react-widget ==0.6.0.0
   - GLFW-b ==1.4.8.1
   - glib ==0.13.5.0
-  - Glob ==0.8.0
+  - Glob ==0.9.1
   - glob-posix ==0.1.0.1
   - gloss ==1.11.1.1
+  - gloss-accelerate ==2.0.0.0
+  - gloss-algorithms ==1.11.1.1
+  - gloss-raster ==1.11.1.1
+  - gloss-raster-accelerate ==2.0.0.0
   - gloss-rendering ==1.11.1.1
   - GLURaw ==2.0.0.3
   - GLUT ==2.7.0.12
   - gluturtle ==0.0.58.1
   - gnuplot ==0.5.4.2
+  - goggles ==0.1.0.3
   - gogol ==0.3.0
   - gogol-adexchange-buyer ==0.3.0
   - gogol-adexchange-seller ==0.3.0
@@ -922,12 +987,12 @@ default-package-overrides:
   - gogol-youtube-reporting ==0.3.0
   - google-cloud ==0.0.4
   - google-oauth2-jwt ==0.2.2
+  - google-translate ==0.4.1
   - GPipe ==2.2.3
-  - GPipe-GLFW ==1.4.1.1
   - gpolyline ==0.1.0.1
   - graph-core ==0.3.0.0
   - graphs ==0.7
-  - graphviz ==2999.18.1.2
+  - graphviz ==2999.19.0.0
   - graph-wrapper ==0.2.5.1
   - gravatar ==0.8.0
   - graylog ==0.1.0.1
@@ -942,77 +1007,73 @@ default-package-overrides:
   - grouped-list ==0.2.1.4
   - groupoids ==4.0
   - groups ==0.4.1.0
-  - gtk ==0.14.7
   - gtk2hs-buildtools ==0.13.3.1
-  - gtk3 ==0.14.8
-  - gtksourceview3 ==0.13.3.1
   - gym-http-api ==0.1.0.0
   - H ==0.9.0.1
   - h2c ==1.0.0
-  - hackage-db ==1.22
+  - hackage-db ==2.0
   - hackage-security ==0.5.2.2
-  - hackernews ==1.2.0.0
-  - haddock ==2.17.4
-  - haddock-api ==2.17.4
+  - hackernews ==1.3.0.0
   - haddock-library ==1.4.3
-  - haddock-test ==0.0.1
   - hailgun ==0.4.1.6
   - hailgun-simple ==0.1.0.0
-  - hakyll ==4.9.8.0
-  - hakyll-favicon ==0.1.0
+  - hakyll ==4.10.0.0
   - half ==0.2.2.3
-  - hamilton ==0.1.0.0
+  - hamilton ==0.1.0.1
   - hamlet ==1.2.0
   - HandsomeSoup ==0.4.2
   - handwriting ==0.1.0.3
   - hapistrano ==0.3.5.0
   - happstack-hsp ==7.3.7.3
   - happstack-jmacro ==7.0.12
-  - happstack-server ==7.4.6.4
+  - happstack-server ==7.5.0.1
   - happstack-server-tls ==7.1.6.4
   - happy ==1.19.8
   - harp ==0.4.3
   - hasbolt ==0.1.3.0
   - hashable ==1.2.6.1
   - hashable-time ==0.2.0.1
+  - hashids ==1.0.2.3
   - hashmap ==1.3.2
   - hashtables ==1.2.2.1
   - haskeline ==0.7.4.2
   - haskell-gi ==0.20.3
-  - haskell-gi-base ==0.20.7
+  - haskell-gi-base ==0.20.8
   - haskell-gi-overloading ==1.0
   - haskell-import-graph ==1.0.3
   - haskell-lexer ==1.0.1
-  - haskell-lsp ==0.1.0.0
+  - haskell-lsp ==0.2.0.0
+  - haskell-lsp-client ==1.0.0.0
+  - haskell-names ==0.9.0
   - haskell-neo4j-client ==0.3.2.4
   - HaskellNet ==0.5.1
   - HaskellNet-SSL ==0.3.4.0
-  - haskell-packages ==0.5
   - haskell-spacegoo ==0.2.0.1
   - haskell-src ==1.0.2.0
-  - haskell-src-exts ==1.18.2
+  - haskell-src-exts ==1.19.1
   - haskell-src-exts-simple ==1.19.0.0
   - haskell-src-exts-util ==0.2.1.2
   - haskell-src-meta ==0.8.0.1
-  - haskell-tools-ast ==0.8.1.0
-  - haskell-tools-backend-ghc ==0.8.1.0
-  - haskell-tools-cli ==0.8.0.0
-  - haskell-tools-daemon ==0.8.1.0
-  - haskell-tools-debug ==0.8.1.0
-  - haskell-tools-demo ==0.8.1.0
-  - haskell-tools-prettyprint ==0.8.1.0
-  - haskell-tools-refactor ==0.8.1.0
-  - haskell-tools-rewrite ==0.8.1.0
-  - haskintex ==0.7.0.1
-  - hasmin ==0.3.3.1
-  - hasql ==0.19.18.2
+  - haskell-tools-ast ==1.0.0.2
+  - haskell-tools-backend-ghc ==1.0.0.2
+  - haskell-tools-builtin-refactorings ==1.0.0.2
+  - haskell-tools-cli ==1.0.0.2
+  - haskell-tools-daemon ==1.0.0.2
+  - haskell-tools-debug ==1.0.0.2
+  - haskell-tools-demo ==1.0.0.2
+  - haskell-tools-prettyprint ==1.0.0.2
+  - haskell-tools-refactor ==1.0.0.2
+  - haskell-tools-rewrite ==1.0.0.2
+  - haskintex ==0.8.0.0
+  - hasmin ==1.0
+  - hasql ==1.1.1
   - hasql-migration ==0.1.3
+  - hasql-optparse-applicative ==0.2.4
   - hasql-pool ==0.4.3
   - hasql-transaction ==0.5.2
   - hastache ==0.6.1
   - hasty-hamiltonian ==1.3.0
   - HaTeX ==3.17.3.1
-  - hatex-guide ==1.3.1.6
   - haxl ==0.5.1.0
   - haxl-amazonka ==0.1.1
   - HaXml ==1.25.4
@@ -1020,13 +1081,11 @@ default-package-overrides:
   - hbeanstalk ==0.2.4
   - Hclip ==3.0.0.4
   - HCodecs ==0.5
-  - hcwiid ==0.0.6.1
   - hdaemonize ==0.5.4
   - HDBC ==2.4.0.2
   - HDBC-mysql ==0.7.1.0
   - HDBC-session ==0.1.1.1
-  - hdevtools ==0.1.6.0
-  - hdocs ==0.5.2.1
+  - hdevtools ==0.1.6.1
   - heap ==1.0.3
   - heaps ==0.3.5
   - heatshrink ==0.1.0.0
@@ -1039,6 +1098,7 @@ default-package-overrides:
   - heterocephalus ==1.0.5.1
   - hex ==0.1.2
   - hexml ==0.3.3
+  - hexml-lens ==0.2.1
   - hexpat ==0.20.13
   - hexstring ==0.11.1
   - hformat ==0.3.1.0
@@ -1047,55 +1107,58 @@ default-package-overrides:
   - hidapi ==0.1.4
   - hidden-char ==0.1.0.1
   - hierarchical-clustering ==0.4.6
+  - higher-leveldb ==0.4.0.1
   - highjson ==0.4.0.0
   - highjson-swagger ==0.4.0.0
   - highjson-th ==0.4.0.0
-  - highlight ==1.0.0.1
   - highlighting-kate ==0.6.4
   - hinotify ==0.3.9
   - hint ==0.7.0
-  - hinterface ==0.5.0.2
+  - hip ==1.5.3.0
   - histogram-fill ==0.8.5.0
   - hit ==0.6.3
   - hjsmin ==0.2.0.2
-  - hjsonpointer ==1.2.0
-  - hjsonschema ==1.6.3
+  - hjsonpointer ==1.3.0
+  - hjsonschema ==1.7.1
   - hlibgit2 ==0.18.0.16
   - hlibsass ==0.1.6.1
   - hlint ==2.0.11
-  - hmatrix ==0.18.0.0
+  - hmatrix ==0.18.1.0
   - hmatrix-gsl ==0.18.0.1
   - hmatrix-gsl-stats ==0.4.1.7
+  - hmatrix-morpheus ==0.1.1.1
+  - hmatrix-repa ==0.1.2.2
   - hmatrix-special ==0.4.0.1
   - hmpfr ==0.4.3
-  - hoauth2 ==1.3.0
+  - hnix ==0.3.4
+  - hoauth2 ==1.5.1
   - hocilib ==0.2.0
+  - Hoed ==0.4.0
   - holy-project ==0.2.0.1
+  - hOpenPGP ==2.5.5
+  - hopenpgp-tools ==0.19.5
   - hopfli ==0.2.2.1
-  - hosc ==0.15
+  - hosc ==0.16
   - hostname ==1.0
   - hostname-validate ==1.0.0
   - hourglass ==0.2.10
   - hourglass-orphans ==0.1.0.0
   - hp2pretty ==0.8.0.2
-  - hpack ==0.18.1
+  - hpack ==0.21.2
   - hpc-coveralls ==1.0.10
-  - hPDB ==1.2.0.10
-  - hPDB-examples ==1.2.0.8
   - HPDF ==1.4.10
-  - hpio ==0.8.0.10
-  - hpp ==0.4.1
+  - hpio ==0.9.0.2
+  - hpp ==0.5.1
   - hpqtypes ==1.5.1.1
+  - hprotoc ==2.4.6
   - hquantlib ==0.0.4.0
   - hreader ==1.1.0
   - hreader-lens ==0.1.3.0
   - hruby ==0.3.5
-  - hsass ==0.4.2
+  - hsass ==0.5.0
   - hsb2hs ==0.3.1
-  - hs-bibutils ==5.5
+  - hs-bibutils ==6.2.0.1
   - hscolour ==1.24.2
-  - hscurses ==1.4.2.0
-  - hsdev ==0.2.5.1
   - hsdns ==1.7
   - hsebaysdk ==0.4.0.0
   - hse-cpp ==0.2
@@ -1107,8 +1170,9 @@ default-package-overrides:
   - hsignal ==0.2.7.5
   - hsinstall ==1.6
   - hslogger ==1.2.10
-  - hslua ==0.4.1
-  - hslua-aeson ==0.1.0.4
+  - hslua ==0.9.3
+  - hslua-aeson ==0.3.0.1
+  - hslua-module-text ==0.1.2.1
   - hsndfile ==0.8.0
   - hsndfile-vector ==0.5.2
   - HsOpenSSL ==0.11.4.11
@@ -1123,14 +1187,13 @@ default-package-overrides:
   - hspec-expectations ==0.8.2
   - hspec-expectations-lifted ==0.10.0
   - hspec-expectations-pretty-diff ==0.7.2.4
-  - hspec-golden-aeson ==0.2.1.0
-  - hspec-megaparsec ==0.3.1
+  - hspec-golden-aeson ==0.4.0.0
+  - hspec-megaparsec ==1.0.0
   - hspec-meta ==2.4.4
   - hspec-pg-transact ==0.1.0.2
-  - hspec-setup ==0.2.1.0
   - hspec-smallcheck ==0.4.2
-  - hspec-wai ==0.8.0
-  - hspec-wai-json ==0.8.0
+  - hspec-wai ==0.9.0
+  - hspec-wai-json ==0.9.0
   - hspec-webdriver ==1.2.0
   - hsshellscript ==3.4.5
   - hstatistics ==0.3
@@ -1140,11 +1203,13 @@ default-package-overrides:
   - hsx2hs ==0.14.1.1
   - hsx-jmacro ==7.3.8
   - hsyslog ==5.0.1
+  - hsyslog-udp ==0.2.0
   - htaglib ==1.1.1
   - HTF ==0.13.2.2
   - html ==1.0.1.2
   - html-conduit ==1.2.1.2
   - html-email-validate ==0.2.0.0
+  - html-entity-map ==0.1.0.0
   - htoml ==1.0.0.3
   - HTTP ==4000.3.9
   - http2 ==1.6.3
@@ -1155,30 +1220,35 @@ default-package-overrides:
   - http-common ==0.8.2.0
   - http-conduit ==2.2.4
   - http-date ==0.0.6.1
-  - httpd-shed ==0.4.0.3
   - http-link-header ==1.0.3
-  - http-media ==0.6.4
+  - http-media ==0.7.1.1
   - http-reverse-proxy ==0.4.5
   - http-streams ==0.8.5.5
   - http-types ==0.9.1
   - human-readable-duration ==0.2.0.3
-  - HUnit ==1.5.0.0
+  - HUnit ==1.6.0.0
   - HUnit-approx ==1.1.1.1
-  - hunit-dejafu ==0.6.0.0
+  - hunit-dejafu ==0.7.1.1
   - hvect ==0.4.0.0
-  - hw-balancedparens ==0.1.0.2
-  - hw-bits ==0.5.0.3
+  - hw-balancedparens ==0.2.0.1
+  - hw-bits ==0.7.0.2
+  - hw-conduit ==0.2.0.3
   - hw-diagnostics ==0.0.0.5
   - hweblib ==0.6.3
-  - hw-excess ==0.1.0.1
+  - hw-excess ==0.2.0.0
+  - hw-hedgehog ==0.1.0.1
+  - hw-hspec-hedgehog ==0.1.0.0
   - hw-int ==0.0.0.3
+  - hw-json ==0.6.0.0
+  - hw-mquery ==0.1.0.1
   - hworker ==0.1.0.1
   - hw-parser ==0.0.0.3
-  - hw-prim ==0.4.0.5
-  - hw-rankselect ==0.8.0.2
+  - hw-prim ==0.5.0.0
+  - hw-rankselect ==0.10.0.3
   - hw-rankselect-base ==0.2.0.2
   - hw-string-parse ==0.0.0.4
   - hw-succinct ==0.1.0.1
+  - hw-xml ==0.1.0.1
   - hxt ==9.3.1.16
   - hxt-charproperties ==9.2.0.1
   - hxt-css ==0.1.0.3
@@ -1204,31 +1274,34 @@ default-package-overrides:
   - ilist ==0.3.1.0
   - imagesize-conduit ==1.1
   - Imlib ==0.1.2
-  - imm ==1.2.0.0
   - immortal ==0.2.2.1
+  - importify ==1.0
   - include-file ==0.1.0.3
   - incremental-parser ==0.2.5.2
   - indentation-core ==0.0.0.1
   - indentation-parsec ==0.0.0.1
   - indents ==0.4.0.0
-  - inflections ==0.3.0.0
+  - inflections ==0.4.0.0
+  - influxdb ==1.2.2.2
   - ini ==0.3.5
-  - inline-c ==0.5.6.1
-  - inline-c-cpp ==0.1.0.0
-  - inline-java ==0.6.5
+  - inline-c ==0.6.0.5
+  - inline-c-cpp ==0.2.1.0
+  - inline-java ==0.7.1
   - inline-r ==0.9.0.2
   - insert-ordered-containers ==0.2.1.0
+  - inspection-testing ==0.1.2
   - instance-control ==0.1.2.0
   - integer-logarithms ==1.0.2
   - integration ==0.2.1
-  - intero ==0.1.23
+  - intern ==0.9.1.4
   - interpolate ==0.1.1
   - interpolatedstring-perl6 ==1.0.0
+  - Interpolation ==0.3.0
   - interpolation ==0.1.0.2
   - IntervalMap ==0.5.3.1
   - intervals ==0.8.1
   - intro ==0.3.0.1
-  - invariant ==0.4.3
+  - invariant ==0.5
   - invertible ==0.2.0.2
   - io-choice ==0.0.6
   - io-machine ==0.2.0.0
@@ -1236,14 +1309,16 @@ default-package-overrides:
   - io-memoize ==1.1.1.0
   - io-region ==0.1.1
   - io-storage ==0.3
-  - io-streams ==1.4.1.0
+  - io-streams ==1.5.0.1
   - io-streams-haproxy ==1.0.0.2
+  - ip ==1.1.0
   - ip6addr ==0.5.3
   - iproute ==1.7.1
   - IPv6Addr ==1.0.1
   - IPv6DB ==0.2.3
+  - ipython-kernel ==0.9.0.0
   - irc ==0.6.1.0
-  - irc-client ==0.4.4.4
+  - irc-client ==1.0.0.1
   - irc-conduit ==0.2.2.4
   - irc-ctcp ==0.1.3.0
   - irc-dcc ==2.0.1
@@ -1251,8 +1326,8 @@ default-package-overrides:
   - iso3166-country-codes ==0.20140203.8
   - iso639 ==0.1.0.3
   - iso8601-time ==0.1.4
-  - isotope ==0.5.0.1
   - iterable ==3.0
+  - ixset ==1.0.7
   - ixset-typed ==0.3.1.1
   - ix-shapable ==0.1.0
   - jack ==0.7.1.1
@@ -1262,12 +1337,15 @@ default-package-overrides:
   - jmacro-rpc ==0.3.2
   - jmacro-rpc-happstack ==0.3.2
   - jmacro-rpc-snap ==0.3
-  - jni ==0.3.1
+  - jni ==0.5.0
   - jose ==0.6.0.3
   - jose-jwt ==0.7.8
+  - jsaddle ==0.9.4.0
+  - jsaddle-dom ==0.9.2.0
   - js-flot ==0.8.3
   - js-jquery ==3.2.1
   - json ==0.9.1
+  - json-autotype ==1.0.18
   - json-builder ==0.3
   - json-rpc-generic ==0.2.1.2
   - json-schema ==0.7.4.1
@@ -1275,51 +1353,55 @@ default-package-overrides:
   - JuicyPixels ==3.2.9.1
   - JuicyPixels-extra ==0.2.2
   - JuicyPixels-scale-dct ==0.1.1.2
-  - jvm ==0.2.2
-  - jvm-streaming ==0.2
+  - justified-containers ==0.2.0.1
+  - jvm ==0.4.0.1
   - jwt ==0.7.2
   - kan-extensions ==5.0.2
+  - kanji ==3.0.2
   - kansas-comet ==0.4
   - katip ==0.5.2.0
+  - katip-elasticsearch ==0.4.0.3
+  - katydid ==0.1.1.0
   - kawhi ==0.3.0
   - kdt ==0.2.4
-  - keter ==1.4.3.2
   - keycode ==0.2.2
   - keys ==3.11
   - kmeans ==0.1.3
   - knob ==0.1.1
   - koofr-client ==1.0.0.3
-  - kraken ==0.0.3
+  - kraken ==0.1.0
   - l10n ==0.1.0.1
   - labels ==0.3.3
   - lackey ==0.4.6
   - lame ==0.1.1
-  - language-c ==0.6.1
+  - language-c ==0.7.1
   - language-c-quote ==0.12.1
-  - language-dockerfile ==0.3.6.0
-  - language-ecmascript ==0.17.2.0
+  - language-docker ==1.0.0
   - language-fortran ==0.5.1
   - language-glsl ==0.2.1
   - language-haskell-extract ==0.2.4
   - language-java ==0.2.8
   - language-javascript ==0.6.0.10
-  - language-lua2 ==0.1.0.5
-  - language-puppet ==1.3.8.1
-  - language-python ==0.5.4
-  - language-thrift ==0.10.0.0
+  - language-puppet ==1.3.13
+  - lapack-carray ==0.0
+  - lapack-ffi ==0.0
+  - lapack-ffi-tools ==0.0.0.1
+  - large-hashable ==0.1.0.4
   - largeword ==1.2.5
   - latex ==0.1.0.3
-  - lattices ==1.5.0
+  - lattices ==1.7
   - lazyio ==0.1.0.4
+  - lazysmallcheck ==0.6
   - lca ==0.3
-  - leancheck ==0.6.7
-  - leapseconds-announced ==2017
+  - leancheck ==0.7.0
+  - leapseconds-announced ==2017.1.0.1
   - lens ==4.15.4
+  - lens-accelerate ==0.1.0.0
   - lens-action ==0.2.2
   - lens-aeson ==1.0.2
   - lens-datetime ==0.3
-  - lens-family ==1.2.1
-  - lens-family-core ==1.2.1
+  - lens-family ==1.2.2
+  - lens-family-core ==1.2.2
   - lens-family-th ==0.5.0.1
   - lens-labels ==0.1.0.2
   - lens-regex ==0.1.0
@@ -1327,13 +1409,12 @@ default-package-overrides:
   - lentil ==1.0.9.1
   - leveldb-haskell ==0.6.5
   - lexer-applicative ==2.1.0.1
-  - lhs2tex ==1.19
   - libffi ==0.1
   - libgit ==0.3.1
+  - libgraph ==1.14
   - libinfluxdb ==0.0.4
   - libmpd ==0.9.0.7
-  - libnotify ==0.2
-  - librato ==0.2.0.1
+  - liboath-hs ==0.0.1.0
   - libsystemd-journal ==1.4.2
   - libxml-sax ==0.7.5
   - LibZip ==1.0.1
@@ -1341,74 +1422,80 @@ default-package-overrides:
   - lifted-async ==0.9.3.2
   - lifted-base ==0.2.3.11
   - lift-generics ==0.1.2
-  - line ==3.1.0
+  - line ==4.0.1
   - linear ==1.20.7
-  - linear-accelerate ==0.4.1
+  - linear-accelerate ==0.5.0.1
   - linked-list-with-iterator ==0.1.1.0
   - linux-file-extents ==0.2.0.0
   - linux-namespaces ==0.1.2.0
   - List ==0.6.2
-  - list-fusion-probe ==0.1.0.6
   - ListLike ==4.5.1
-  - list-prompt ==0.1.1.0
   - listsafe ==0.1.0.1
   - list-t ==1.0.0.1
-  - llvm-hs ==4.2.0
-  - llvm-hs-pure ==4.1.0.0
+  - llvm-hs ==5.1.1
+  - llvm-hs-pure ==5.1.1
   - lmdb ==0.2.5
+  - load-env ==0.1.2
   - loch-th ==0.2.1
+  - lockfree-queue ==0.2.3.1
   - log ==0.9.0.1
   - log-base ==0.7.4.0
-  - log-domain ==0.11.2
+  - log-domain ==0.12
   - log-elasticsearch ==0.9.1.0
   - logfloat ==0.13.3.3
   - logger-thread ==0.1.0.2
   - logging-effect ==1.2.1
+  - logging-effect-extra ==1.2.1
+  - logging-effect-extra-file ==1.1.1
+  - logging-effect-extra-handler ==1.1.1
   - logging-facade ==0.3.0
   - logging-facade-syslog ==1
   - logict ==0.6.0.2
   - log-postgres ==0.7.0.2
+  - log-warper ==1.8.2
   - loop ==0.3.0
   - lrucache ==1.2.0.0
   - lrucaching ==0.3.2
   - lucid ==2.9.9
-  - lucid-svg ==0.7.0.0
-  - lzma-conduit ==1.1.3.3
+  - lxd-client ==0.1.0.4
+  - lxd-client-config ==0.1.0.1
+  - lzma ==0.0.0.3
+  - lzma-conduit ==1.2.0
   - machines ==0.6.3
   - machines-binary ==0.3.0.3
   - machines-directory ==0.2.1.0
   - machines-io ==0.2.0.13
-  - machines-process ==0.2.0.8
   - magic ==1.1
   - magicbane ==0.1.4
   - mainland-pretty ==0.6.1
-  - makefile ==1.0.0.4
+  - makefile ==1.1.0.0
+  - mallard ==0.6.1.1
   - managed ==1.0.5
   - mandrill ==0.5.3.2
   - markdown ==0.1.16
   - markdown-unlit ==0.4.1
   - markov-chain ==0.0.3.4
-  - markup ==3.1.0
+  - markup ==4.0.3
   - marvin ==0.2.5
   - marvin-interpolate ==1.1.2
   - mathexpr ==0.3.0.0
   - math-functions ==0.2.1.0
-  - matplotlib ==0.5.0
+  - matplotlib ==0.6.0
   - matrices ==0.4.5
   - matrix ==0.3.5.0
   - matrix-market-attoparsec ==0.1.0.8
   - maximal-cliques ==0.1.1
   - mbox ==0.3.4
   - mbox-utility ==0.0.1
+  - mbtiles ==0.6.0.0
   - mcmc-types ==1.0.3
-  - mediabus ==0.4.0.1
-  - mediabus-rtp ==0.4.0.1
   - median-stream ==0.7.0.0
   - med-module ==0.1.1
-  - megaparsec ==5.3.1
+  - megaparsec ==6.3.0
   - mega-sdist ==0.3.0.5
   - memory ==0.14.10
   - MemoTrie ==0.6.8
+  - mercury-api ==0.1.0.1
   - mersenne-random-pure64 ==0.2.2.0
   - messagepack ==0.5.4
   - messagepack-rpc ==0.5.1
@@ -1423,26 +1510,37 @@ default-package-overrides:
   - microlens-mtl ==0.1.11.0
   - microlens-platform ==0.3.9.0
   - microlens-th ==0.4.1.1
+  - microsoft-translator ==0.1.0.0
+  - microspec ==0.1.0.0
   - microstache ==1.0.1.1
   - midi ==0.2.2.1
   - midi-music-box ==0.0.0.4
   - mighty-metropolis ==1.2.0
+  - milena ==0.5.2.0
   - mime-mail ==0.4.14
-  - mime-mail-ses ==0.3.2.3
+  - mime-mail-ses ==0.4.0.0
   - mime-types ==0.1.0.7
+  - minimorph ==0.1.6.1
   - minio-hs ==0.3.2
+  - miniutter ==0.4.6.0
   - mintty ==0.1.1
-  - miso ==0.4.0.0
+  - misfortune ==0.1.1.2
+  - miso ==0.10.0.0
   - missing-foreign ==0.1.1
   - MissingH ==1.4.0.1
-  - mixed-types-num ==0.2.0.1
+  - mixed-types-num ==0.3.1.4
   - mltool ==0.1.0.2
   - mmap ==0.5.9
-  - mmorph ==1.0.9
+  - mmark ==0.0.3.0
+  - mmark-ext ==0.0.1.1
+  - mmorph ==1.1.0
   - mnist-idx ==0.1.2.8
   - mockery ==0.3.5
-  - model ==0.3
+  - model ==0.4.4
+  - modern-uri ==0.1.2.0
   - modify-fasta ==0.8.2.3
+  - moesocks ==1.0.0.43
+  - mole ==0.0.6
   - monad-control ==1.0.2.2
   - monad-control-aligned ==0.0.1
   - monad-coroutine ==0.9.0.3
@@ -1450,14 +1548,17 @@ default-package-overrides:
   - monad-extras ==0.6.0
   - monad-http ==0.1.0.0
   - monadic-arrays ==0.2.2
-  - monad-journal ==0.7.2
+  - monad-journal ==0.8.1
   - monadloc ==0.7.1
-  - monad-logger ==0.3.25.1
+  - monad-logger ==0.3.26
   - monad-logger-json ==0.1.0.0
   - monad-logger-prefix ==0.1.6
   - monad-logger-syslog ==0.1.4.0
   - monad-loops ==0.4.3
-  - monad-metrics ==0.1.0.2
+  - monad-memo ==0.4.1
+  - monad-metrics ==0.2.1.0
+  - monad-mock ==0.2.0.0
+  - monadoid ==0.0.2
   - monad-par ==0.3.4.8
   - monad-parallel ==0.7.2.2
   - monad-par-extras ==0.3.3
@@ -1466,7 +1567,9 @@ default-package-overrides:
   - monad-products ==4.0.1
   - MonadPrompt ==1.0.0.5
   - MonadRandom ==0.5.1
+  - monad-recorder ==0.1.0
   - monad-skeleton ==0.1.5
+  - monad-st ==0.2.4.1
   - monads-tf ==0.1.0.3
   - monad-time ==0.2
   - monad-unlift ==0.2.0
@@ -1490,17 +1593,19 @@ default-package-overrides:
   - multiset ==0.3.3
   - multistate ==0.7.1.2
   - murmur-hash ==0.1.0.9
-  - mushu ==0.1.1
   - MusicBrainz ==0.3.1
-  - mustache ==2.2.3
+  - mustache ==2.3.0
   - mutable-containers ==0.3.3
   - mwc-probability ==1.3.0
   - mwc-random ==0.13.6.0
+  - mwc-random-accelerate ==0.1.0.0
   - mysql ==0.1.4
-  - mysql-haskell ==0.8.0.0
-  - mysql-haskell-openssl ==0.8.0.0
+  - mysql-haskell ==0.8.3.0
+  - mysql-haskell-nem ==0.1.0.0
+  - mysql-haskell-openssl ==0.8.3.0
   - mysql-simple ==0.4.4
   - nagios-check ==0.3.2
+  - nakadi-client ==0.3.0.0
   - names-th ==0.2.0.3
   - nano-erl ==0.1.0.1
   - nanospec ==0.2.1
@@ -1510,7 +1615,10 @@ default-package-overrides:
   - natural-transformation ==0.4
   - ndjson-conduit ==0.1.0.5
   - neat-interpolation ==0.3.2.1
+  - netlib-carray ==0.0
+  - netlib-ffi ==0.0
   - netpbm ==1.0.2
+  - nettle ==0.2.0
   - netwire ==5.0.2
   - netwire-input ==0.0.6
   - netwire-input-glfw ==0.0.6
@@ -1527,10 +1635,10 @@ default-package-overrides:
   - network-multicast ==0.2.0
   - Network-NineP ==0.4.1
   - network-simple ==0.4.0.5
-  - network-transport ==0.4.4.0
-  - network-transport-composed ==0.2.0.1
+  - network-transport ==0.5.2
+  - network-transport-composed ==0.2.1
   - network-transport-inmemory ==0.5.2
-  - network-transport-tcp ==0.5.1
+  - network-transport-tcp ==0.6.0
   - network-transport-tests ==0.2.4.2
   - network-uri ==2.6.1.0
   - newtype ==0.2
@@ -1540,29 +1648,31 @@ default-package-overrides:
   - nicify-lib ==1.0.1
   - NineP ==0.0.2.1
   - nix-paths ==1.0.1
+  - NoHoed ==0.1.1
   - nonce ==1.0.5
   - nondeterminism ==1.4
   - non-empty ==0.3
   - non-empty-sequence ==0.2.0.2
   - non-negative ==0.1.1.2
+  - normaldistribution ==1.1.0.3
+  - normalization-insensitive ==2.0.1
   - NoTrace ==0.3.0.2
   - nsis ==0.3.2
+  - n-tuple ==0.0.1.1
   - numbers ==3000.2.0.1
   - numeric-extras ==0.1
   - numeric-prelude ==0.4.2
-  - numeric-quest ==0.2.0.1
-  - numhask ==0.0.9
-  - numhask-range ==0.0.4
+  - numhask ==0.1.3
+  - numhask-range ==0.1.2
   - NumInstances ==1.4
   - numtype-dk ==0.5.0.1
   - nvim-hs ==0.2.4
   - nvim-hs-contrib ==0.2.0
   - nvim-hs-ghcid ==0.2.0
-  - oanda-rest-api ==0.4.1
+  - nvvm ==0.8.0.1
   - objective ==1.1.1
   - ObjectName ==1.1.0.1
-  - octane ==0.20.2
-  - Octree ==0.5.4.4
+  - ochintin-daicho ==0.1.0.1
   - oeis ==0.3.9
   - ofx ==0.4.2.0
   - old-locale ==1.0.0.7
@@ -1573,8 +1683,8 @@ default-package-overrides:
   - online ==0.2.0
   - Only ==0.1
   - oo-prototypes ==0.1.0.0
-  - opaleye ==0.5.4.0
-  - opaleye-trans ==0.3.7
+  - opaleye ==0.6.0.0
+  - opaleye-trans ==0.4.2
   - OpenAL ==1.7.0.4
   - open-browser ==0.2.1.0
   - openexr-write ==0.1.0.1
@@ -1589,45 +1699,44 @@ default-package-overrides:
   - opml-conduit ==0.6.0.4
   - optional-args ==1.0.1
   - options ==1.2.1.1
-  - optparse-applicative ==0.13.2.0
-  - optparse-generic ==1.2.2
-  - optparse-helper ==0.2.1.1
-  - optparse-simple ==0.0.4
+  - optparse-applicative ==0.14.0.0
+  - optparse-generic ==1.2.3
+  - optparse-simple ==0.1.0
   - optparse-text ==0.1.1.0
-  - osdkeys ==0.0
-  - overloaded-records ==0.4.2.0
   - package-description-remote ==0.2.0.0
-  - packdeps ==0.4.3
-  - packunused ==0.1.2
+  - packdeps ==0.4.4
   - pager ==0.1.1.0
   - pagerduty ==0.0.8
   - pagination ==0.2.1
   - palette ==0.1.0.5
-  - pandoc ==1.19.2.4
-  - pandoc-citeproc ==0.10.5.1
-  - pandoc-types ==1.17.0.5
+  - pandoc ==2.0.5
+  - pandoc-citeproc ==0.12.1.1
+  - pandoc-types ==1.17.3
   - pango ==0.13.4.0
-  - papillon ==0.1.0.4
+  - papillon ==0.1.0.5
   - parallel ==3.2.1.1
   - parallel-io ==0.3.3
   - parseargs ==0.2.0.8
   - parsec ==3.1.11
   - parsec-numeric ==0.1.0.0
   - ParsecTools ==0.0.2.0
-  - parser-combinators ==0.1.0
+  - parser-combinators ==0.2.1
   - parsers ==0.12.7
   - partial-handler ==1.0.2
   - partial-isomorphisms ==0.2.2.1
   - partial-order ==0.1.2.1
-  - patat ==0.5.2.2
-  - path ==0.5.13
+  - partial-semigroup ==0.3.0.2
+  - path ==0.6.1
   - path-extra ==0.0.6
-  - path-io ==1.2.2
+  - path-io ==1.3.3
   - path-pieces ==0.2.1
+  - path-text-utf8 ==0.0.1.0
   - pathtype ==0.8
   - pathwalk ==0.3.1.2
   - patience ==0.1.1
   - pattern-arrows ==0.0.2
+  - pcf-font ==0.2.2.0
+  - pcf-font-embed ==0.1.1.0
   - pcre-heavy ==1.0.0.2
   - pcre-light ==0.4.0.4
   - pcre-utils ==0.1.8.1.1
@@ -1635,18 +1744,18 @@ default-package-overrides:
   - pdf-toolbox-content ==0.0.5.1
   - pdf-toolbox-core ==0.0.4.1
   - pdf-toolbox-document ==0.0.7.1
+  - pell ==0.1.1.0
   - pem ==0.2.2
-  - perf ==0.1.2
-  - persistable-record ==0.5.1.1
+  - perf ==0.3.0
+  - persistable-record ==0.6.0.0
   - persistable-types-HDBC-pg ==0.0.1.5
   - persistent ==2.7.1
   - persistent-mongoDB ==2.6.0
   - persistent-mysql ==2.6.2.1
-  - persistent-mysql-haskell ==0.3.0.0
-  - persistent-postgresql ==2.6.2
-  - persistent-redis ==2.5.2
+  - persistent-mysql-haskell ==0.3.5
+  - persistent-postgresql ==2.6.2.1
   - persistent-refs ==0.4
-  - persistent-sqlite ==2.6.3
+  - persistent-sqlite ==2.6.4
   - persistent-template ==2.5.3
   - pgp-wordlist ==0.1.0.2
   - pg-transact ==0.1.0.1
@@ -1657,18 +1766,20 @@ default-package-overrides:
   - pid1 ==0.1.2.0
   - pinboard ==0.9.12.6
   - pinch ==0.3.2.0
-  - pinchot ==0.24.0.0
   - pipes ==4.3.7
+  - pipes-aeson ==0.4.1.8
   - pipes-attoparsec ==0.5.1.5
   - pipes-bytestring ==2.1.6
-  - pipes-cacophony ==0.5.0
-  - pipes-category ==0.2.0.1
+  - pipes-category ==0.3.0.0
   - pipes-concurrency ==2.0.8
+  - pipes-csv ==1.4.3
   - pipes-extras ==1.0.12
-  - pipes-fluid ==0.5.0.3
+  - pipes-fastx ==0.3.0.0
+  - pipes-fluid ==0.6.0.0
   - pipes-group ==1.0.8
-  - pipes-misc ==0.3.0.0
+  - pipes-misc ==0.4.0.1
   - pipes-mongodb ==0.1.0.0
+  - pipes-network ==0.6.4.1
   - pipes-parse ==3.0.8
   - pipes-random ==1.0.0.4
   - pipes-safe ==2.2.6
@@ -1679,35 +1790,29 @@ default-package-overrides:
   - placeholders ==0.1
   - plan-b ==0.2.1
   - plot ==0.2.3.9
-  - plot-gtk ==0.2.0.4
-  - plot-gtk3 ==0.1.0.2
-  - plot-gtk-ui ==0.3.0.2
-  - plot-light ==0.2.7
   - pointed ==5
   - pointedlist ==0.6.1
   - pointful ==1.0.9
   - pointless-fun ==1.1.0.6
-  - point-octree ==0.5.5.3
   - poll ==0.0
   - poly-arity ==0.1.0
   - polynomials-bernstein ==1.1.2
   - polyparse ==1.12
   - pooled-io ==0.0.2.1
+  - PortMidi ==0.1.6.1
   - posix-paths ==0.2.1.3
-  - posix-realtime ==0.0.0.4
   - postgresql-binary ==0.12.1
   - postgresql-libpq ==0.9.3.1
+  - postgresql-query ==3.3.0
   - postgresql-schema ==0.1.14
   - postgresql-simple ==0.5.3.0
   - postgresql-simple-migration ==0.1.11.0
-  - postgresql-simple-opts ==0.2.0.2
-  - postgresql-simple-queue ==0.5.1.1
+  - postgresql-simple-queue ==1.0.0
   - postgresql-simple-url ==0.2.0.0
   - postgresql-transactional ==1.1.1
   - postgresql-typed ==0.5.2
   - post-mess-age ==0.2.1.0
   - pqueue ==1.3.2.3
-  - prednote ==0.36.0.4
   - pred-set ==0.0.1
   - pred-trie ==0.5.1.2
   - prefix-units ==0.2.0
@@ -1727,11 +1832,13 @@ default-package-overrides:
   - pretty-show ==1.6.15
   - pretty-simple ==2.0.1.0
   - pretty-types ==0.2.3.1
+  - prim-array ==0.2.1
   - primes ==0.2.1.0
   - primitive ==0.6.2.0
   - printcess ==0.1.0.3
   - probability ==0.2.5.1
   - process-extras ==0.7.2
+  - product-isomorphic ==0.0.3.1
   - product-profunctors ==0.8.0.3
   - profiterole ==0.1
   - profiteur ==0.4.3.0
@@ -1739,47 +1846,55 @@ default-package-overrides:
   - profunctors ==5.2.1
   - projectroot ==0.2.0.1
   - project-template ==0.2.0
-  - prometheus-client ==0.2.0
-  - prometheus-metrics-ghc ==0.2.0
+  - prometheus-client ==0.3.0
+  - prometheus-metrics-ghc ==0.3.0
+  - promises ==0.3
   - prompt ==0.1.1.2
   - protobuf ==0.2.1.1
   - protobuf-simple ==0.1.0.5
   - protocol-buffers ==2.4.6
   - protocol-buffers-descriptor ==2.4.6
-  - proto-lens ==0.2.1.0
+  - proto-lens ==0.2.2.0
   - proto-lens-arbitrary ==0.1.1.1
-  - proto-lens-combinators ==0.1.0.7
-  - proto-lens-descriptors ==0.2.1.0
+  - proto-lens-combinators ==0.1.0.8
+  - proto-lens-descriptors ==0.2.2.0
   - proto-lens-optparse ==0.1.0.4
-  - proto-lens-protobuf-types ==0.2.1.0
-  - proto-lens-protoc ==0.2.1.0
-  - protolude ==0.1.10
+  - proto-lens-protobuf-types ==0.2.2.0
+  - proto-lens-protoc ==0.2.2.3
+  - protolude ==0.2
   - proxied ==0.3
   - psql-helpers ==0.1.0.0
   - PSQueue ==1.1
   - psqueues ==0.2.4.0
-  - publicsuffix ==0.20170508
+  - pthread ==0.2.0
+  - publicsuffix ==0.20170802
   - pure-io ==0.2.1
   - pureMD5 ==2.1.3
   - purescript-bridge ==0.11.1.2
-  - pusher-http-haskell ==1.2.0.1
+  - pusher-http-haskell ==1.5.0.1
   - pwstore-fast ==2.4.4
+  - qchas ==1.0.1.0
+  - qm-interpolated-string ==0.2.1.0
   - QuasiText ==0.1.2.6
-  - questioner ==0.1.1.0
   - quickbench ==1.0
-  - QuickCheck ==2.9.2
+  - QuickCheck ==2.10.1
   - quickcheck-arbitrary-adt ==0.2.0.0
   - quickcheck-assertions ==0.3.0
+  - quickcheck-classes ==0.3.1
   - quickcheck-combinators ==0.0.2
-  - quickcheck-instances ==0.3.12
+  - quickcheck-instances ==0.3.16
   - quickcheck-io ==0.2.0
+  - quickcheck-properties ==0.1
   - quickcheck-simple ==0.1.0.2
   - quickcheck-special ==0.1.0.6
+  - quickcheck-state-machine ==0.3.0
   - quickcheck-text ==0.1.2.1
   - quickcheck-unicode ==1.0.1.0
-  - raaz ==0.1.1
+  - quickcheck-with-counterexamples ==1.0
+  - raaz ==0.2.0
   - rainbow ==0.28.0.4
   - rainbox ==0.18.0.10
+  - rakuten ==0.1.0.4
   - ramus ==0.1.2
   - random ==1.1
   - random-fu ==0.2.7.0
@@ -1788,13 +1903,14 @@ default-package-overrides:
   - random-tree ==0.6.0.5
   - range ==0.1.2.0
   - range-set-list ==0.1.2.0
-  - rank1dynamic ==0.3.3.0
+  - rank1dynamic ==0.4.0
   - rank-product ==0.2.0.1
   - Rasterific ==0.7.2.1
   - rasterific-svg ==0.3.3
   - ratel ==0.3.7
-  - ratel-wai ==0.2.0
-  - rattletrap ==2.5.0
+  - ratel-wai ==0.3.1
+  - ratio-int ==0.1.2
+  - rattletrap ==3.1.2
   - rawfilepath ==0.2.4
   - rawstring-qm ==0.2.3.0
   - raw-strings-qq ==1.1
@@ -1802,11 +1918,9 @@ default-package-overrides:
   - rdtsc ==1.3.0.1
   - reactive-banana ==1.1.0.1
   - readable ==0.3.1
-  - ReadArgs ==1.2.3
   - read-editor ==0.1.0.2
   - read-env-var ==1.0.0.0
-  - readline ==1.0.3.0
-  - rebase ==1.0.8.1
+  - rebase ==1.1.1
   - recursion-schemes ==5.0.2
   - redis-io ==0.7.0
   - redis-resp ==0.4.0
@@ -1822,7 +1936,7 @@ default-package-overrides:
   - reform-happstack ==0.2.5.2
   - reform-hsp ==0.2.7.1
   - RefSerialize ==0.4.0
-  - regex ==1.0.1.3
+  - ref-tf ==0.4.0.1
   - regex-applicative ==0.3.3
   - regex-applicative-text ==0.1.0.1
   - regex-base ==0.93.2
@@ -1834,42 +1948,43 @@ default-package-overrides:
   - regex-posix ==0.95.2
   - regex-tdfa ==1.2.2
   - regex-tdfa-text ==1.0.0.3
-  - regex-with-pcre ==1.0.1.3
   - reinterpret-cast ==0.1.0
-  - relational-query ==0.9.5.1
-  - relational-query-HDBC ==0.6.4.2
-  - relational-record ==0.1.8.0
-  - relational-schemas ==0.1.4.2
+  - relational-query ==0.11.0.0
+  - relational-query-HDBC ==0.6.6.1
+  - relational-record ==0.2.1.2
+  - relational-schemas ==0.1.6.1
+  - rematch ==0.2.0.0
   - renderable ==0.2.0.1
-  - RepLib ==0.5.4
+  - repa ==3.4.1.3
+  - repa-algorithms ==3.4.1.2
+  - repa-io ==3.4.1.1
   - repline ==0.1.7.0
-  - req ==0.2.0
-  - req-conduit ==0.1.0
-  - rerebase ==1.0.3
+  - req ==1.0.0
+  - req-conduit ==1.0.0
   - reroute ==0.4.1.0
-  - resolve-trivial-conflicts ==0.3.2.4
   - resource-pool ==0.2.3.2
-  - resourcet ==1.1.9
+  - resourcet ==1.1.10
   - rest-client ==0.5.1.1
   - rest-core ==0.39
   - rest-gen ==0.20.0.1
   - rest-happstack ==0.3.1.1
-  - rest-snap ==0.2.0.1
+  - rest-snap ==0.3.0.0
   - rest-stringmap ==0.2.0.6
   - rest-types ==1.14.1.1
   - rest-wai ==0.2.0.1
   - result ==0.2.6.0
-  - rethinkdb ==2.2.0.10
   - rethinkdb-client-driver ==0.0.25
   - retry ==0.7.5.1
   - rev-state ==0.1.2
   - rfc5051 ==0.1.0.3
-  - rng-utils ==0.2.1
-  - rose-trees ==0.0.4.3
+  - riak ==1.1.2.3
+  - riak-protobuf ==0.23.0.0
+  - RNAlien ==1.3.7
+  - rng-utils ==0.3.0
+  - roles ==0.2.0.0
+  - rose-trees ==0.0.4.4
   - rot13 ==0.2.0.1
-  - rotating-log ==0.4.2
   - RSA ==2.3.0
-  - rss-conduit ==0.3.1.2
   - runmemo ==1.0.0.1
   - rvar ==0.2.0.3
   - s3-signer ==0.3.0.0
@@ -1885,21 +2000,23 @@ default-package-overrides:
   - sandi ==0.4.1
   - sandman ==0.2.0.1
   - say ==0.1.0.0
+  - sbp ==2.3.2
+  - sbv ==7.4
+  - scalendar ==1.2.0
+  - SCalendar ==1.1.0
   - scalpel ==0.5.1
   - scalpel-core ==0.5.1
   - scanner ==0.2
-  - schematic ==0.1.6.0
+  - schematic ==0.4.2.0
   - scientific ==0.3.5.2
   - scotty ==0.11.0
-  - scrape-changes ==0.1.0.5
   - scrypt ==0.5.0
-  - SDL ==0.6.6.0
-  - sdl2 ==2.2.0
+  - sdl2 ==2.3.0
   - sdl2-gfx ==0.2
   - sdl2-image ==2.0.0
   - sdl2-mixer ==0.1
-  - sdl2-ttf ==1.0.0
-  - search-algorithms ==0.2.0
+  - sdl2-ttf ==2.0.2
+  - search-algorithms ==0.3.0
   - securemem ==0.1.9
   - SegmentTree ==0.3
   - selda ==0.1.11.2
@@ -1911,71 +2028,79 @@ default-package-overrides:
   - semiring-simple ==1.0.0.1
   - semver ==0.3.3.1
   - sendfile ==0.7.9
-  - sensu-run ==0.2.0
+  - sensu-run ==0.4.0.3
   - seqalign ==0.2.0.4
   - seqloc ==0.6.1.1
   - serf ==0.1.1.0
   - servant ==0.11
   - servant-auth-cookie ==0.5.0.5
   - servant-blaze ==0.7.1
-  - servant-cassava ==0.9
+  - servant-cassava ==0.10
   - servant-checked-exceptions ==0.4.1.0
   - servant-client ==0.11
   - servant-docs ==0.11
   - servant-elm ==0.4.0.1
+  - servant-exceptions ==0.1.0
   - servant-foreign ==0.10.1
+  - servant-generic ==0.1.0.1
   - servant-js ==0.9.3.1
   - servant-JuicyPixels ==0.3.0.3
+  - servant-kotlin ==0.1.0.2
   - servant-lucid ==0.7.1
   - servant-mock ==0.8.3
-  - servant-purescript ==0.8.0.1
-  - servant-ruby ==0.2.1.0
+  - servant-pandoc ==0.4.1.4
+  - servant-purescript ==0.9.0.2
+  - servant-rawm ==0.2.0.2
+  - servant-ruby ==0.5.0.0
   - servant-server ==0.11.0.1
   - servant-static-th ==0.1.0.6
-  - servant-subscriber ==0.6.0.0
+  - servant-subscriber ==0.6.0.1
   - servant-swagger ==1.1.4
   - servant-swagger-ui ==0.2.4.3.4.0
+  - servant-websockets ==1.0.0
   - servant-yaml ==0.1.0.0
   - serversession ==1.0.1
+  - serversession-backend-persistent ==1.0.4
+  - serversession-backend-redis ==1.0.2
   - serversession-frontend-wai ==1.0
   - serversession-frontend-yesod ==1.0
   - servius ==1.2.0.3
+  - ses-html ==0.4.0.0
   - set-cover ==0.0.8
   - setenv ==0.1.1.3
   - setlocale ==1.0.0.5
   - set-monad ==0.2.0.0
   - sets ==0.0.5.2
   - SHA ==1.6.4.2
-  - shake ==0.15.11
-  - shake-language-c ==0.10.1
+  - shake ==0.16
+  - shake-language-c ==0.11.0
   - shakespeare ==2.0.14.1
   - shell-conduit ==4.6.1
-  - shelly ==1.6.8.3
+  - shell-escape ==0.2.0
+  - shelly ==1.7.0
   - shikensu ==0.3.7
   - shortcut-links ==0.4.2.0
   - should-not-typecheck ==2.1.0
   - show-prettyprint ==0.2
-  - sibe ==0.2.0.5
   - signal ==0.1.0.4
   - silently ==1.2.5
   - simple ==0.11.2
-  - simple-download ==0.0.2
   - simple-log ==0.9.3
   - simple-reflect ==0.3.2
   - simple-sendfile ==0.2.26
   - simple-session ==0.10.1.1
   - simple-templates ==0.8.0.1
   - singleton-bool ==0.1.2.0
-  - singletons ==2.2
+  - singleton-nats ==0.4.0.3
+  - singletons ==2.3.1
   - siphash ==1.0.3
   - skein ==1.0.9.4
   - skeletons ==0.4.0
-  - skylighting ==0.1.1.5
+  - skylighting ==0.5
+  - slack-web ==0.2.0.1
   - slave-thread ==1.0.2
   - slug ==0.1.7
-  - smallcaps ==0.6.0.4
-  - smallcheck ==1.1.2
-  - smallcheck-series ==0.6
+  - smallcheck ==1.1.3
   - smoothie ==0.4.2.7
   - smtp-mail ==0.1.4.6
   - snap-blaze ==0.2.1.5
@@ -1989,18 +2114,15 @@ default-package-overrides:
   - socket ==0.8.0.1
   - socket-activation ==0.1.0.2
   - socks ==0.5.5
-  - solga ==0.1.0.2
-  - solga-swagger ==0.1.0.2
   - sort ==1.0.0.0
   - sorted-list ==0.2.0.0
-  - sound-collage ==0.2.0.1
   - sourcemap ==0.1.6
   - sox ==0.2.2.7
   - soxlib ==0.0.3
-  - sparkle ==0.5.0.1
   - sparse-linear-algebra ==0.2.9.8
   - spdx ==0.2.2.0
   - special-values ==0.1.0.0
+  - speculate ==0.3.2
   - speculation ==1.5.0.3
   - speedy-slice ==0.3.0
   - sphinx ==0.6.0.2
@@ -2008,32 +2130,27 @@ default-package-overrides:
   - splice ==0.6.1.1
   - split ==0.2.3.2
   - splitmix ==0
-  - split-record ==0.1.1.3
   - Spock ==0.12.0.0
   - Spock-api ==0.12.0.0
   - Spock-api-server ==0.12.0.0
   - Spock-core ==0.12.0.0
   - Spock-lucid ==0.4.0.1
   - Spock-worker ==0.3.1.0
-  - spool ==0.1
   - spreadsheet ==0.1.3.7
   - sqlite-simple ==0.4.14.0
   - sqlite-simple-errors ==0.6.0.0
   - sql-words ==0.1.5.1
+  - squeal-postgresql ==0.1.1.4
   - srcloc ==0.5.1.1
-  - stache ==0.2.2
-  - stackage-curator ==0.14.5
-  - stackage-query ==0.1.2
-  - stackage-types ==1.2.0
-  - stack-run-auto ==0.1.1.4
+  - stache ==1.2.1
+  - stackage-curator ==0.15.1.0
   - stack-type ==0.1.0.0
+  - state-codes ==0.1.3
   - stateref ==0.3
   - statestack ==0.2.0.5
   - StateVar ==1.1.0.4
   - stateWriter ==0.2.9
-  - static-canvas ==0.2.0.3
-  - statistics ==0.13.3.0
-  - stemmer ==0.5.2
+  - statistics ==0.14.0.2
   - stm ==2.4.4.1
   - stm-chans ==3.0.0.4
   - stm-conduit ==3.0.0
@@ -2050,21 +2167,21 @@ default-package-overrides:
   - storable-record ==0.0.3.1
   - storable-tuple ==0.0.3.3
   - storablevector ==0.2.12.1
-  - storablevector-carray ==0.0
   - store ==0.4.3.2
   - store-core ==0.4.1
   - Strafunski-StrategyLib ==5.0.0.10
-  - stratosphere ==0.6.0
-  - streaming ==0.1.4.5
-  - streaming-binary ==0.3.0.1
-  - streaming-bytestring ==0.1.4.6
-  - streaming-commons ==0.1.17
-  - streaming-utils ==0.1.4.7
-  - streaming-wai ==0.1.1
+  - stratosphere ==0.14.0
+  - Stream ==0.4.7.2
+  - streaming ==0.2.0.0
+  - streaming-bytestring ==0.1.5
+  - streaming-commons ==0.1.18
+  - streamly ==0.1.0
   - streamproc ==1.6.2
   - streams ==3.3
   - strict ==0.3.2
   - strict-base-types ==0.5.0
+  - strict-concurrency ==0.2.4.2
+  - strict-types ==0.1.2
   - stringable ==0.1.3
   - stringbuilder ==0.5.0
   - string-class ==0.1.6.5
@@ -2073,23 +2190,28 @@ default-package-overrides:
   - string-conversions ==0.4.0.1
   - string-qq ==0.0.2
   - stringsearch ==0.3.6.6
-  - strive ==3.0.4
+  - string-transform ==0.1.0
+  - stripe-core ==2.2.3
+  - stripe-haskell ==2.2.3
+  - stripe-http-streams ==2.2.3
+  - stripe-tests ==2.2.3
+  - strive ==4.0.1
+  - structured-haskell-mode ==1.1.0
   - stylish-haskell ==0.8.1.0
   - sum-type-boilerplate ==0.1.1
   - sundown ==0.6
   - superbuffer ==0.3.1.1
-  - superrecord ==0.3.0.0
   - svg-builder ==0.1.0.2
   - SVGFonts ==1.6.0.3
-  - svg-tree ==0.6.2
+  - svg-tree ==0.6.2.1
   - swagger ==0.3.0
-  - swagger2 ==2.1.6
+  - swagger2 ==2.2
+  - swagger-petstore ==0.0.1.6
+  - swish ==0.9.1.10
   - syb ==0.7
+  - syb-with-class ==0.6.1.8
   - symbol ==0.2.4
   - symengine ==0.1.2.0
-  - synthesizer-core ==0.8.1.2
-  - synthesizer-dimensional ==0.8.0.2
-  - synthesizer-midi ==0.6.0.4
   - sysinfo ==0.1.1
   - system-argv0 ==0.1.1
   - system-fileio ==0.3.16.3
@@ -2100,7 +2222,6 @@ default-package-overrides:
   - tagged ==0.8.5
   - tagged-binary ==0.2.0.1
   - tagged-identity ==0.1.2
-  - tagshare ==0.0
   - tagsoup ==0.14.2
   - tagstream-conduit ==0.5.5.3
   - tar ==0.5.0.3
@@ -2109,52 +2230,45 @@ default-package-overrides:
   - tasty ==0.11.3
   - tasty-ant-xml ==1.1.1
   - tasty-auto ==0.2.0.0
-  - tasty-dejafu ==0.6.0.0
-  - tasty-discover ==3.0.2
+  - tasty-dejafu ==0.7.1.1
+  - tasty-discover ==4.1.1
   - tasty-expected-failure ==0.11.0.4
   - tasty-fail-fast ==0.0.3
-  - tasty-golden ==2.3.1.1
+  - tasty-golden ==2.3.1.2
+  - tasty-hedgehog ==0.1.0.1
   - tasty-hspec ==1.1.3.2
   - tasty-html ==0.4.1.1
   - tasty-hunit ==0.9.2
   - tasty-kat ==0.0.3
   - tasty-program ==1.0.5
-  - tasty-quickcheck ==0.8.4
+  - tasty-quickcheck ==0.9.1
   - tasty-rerun ==1.1.8
   - tasty-silver ==3.1.10
   - tasty-smallcheck ==0.8.1
   - tasty-stats ==0.2.0.3
   - tasty-tap ==0.0.4
   - tasty-th ==0.1.7
-  - Taxonomy ==1.0.2
+  - Taxonomy ==1.0.3
   - TCache ==0.12.1
   - tce-conf ==1.3
-  - tcp-streams ==0.6.0.0
-  - tcp-streams-openssl ==0.6.0.0
+  - tcp-streams ==1.0.1.0
+  - tcp-streams-openssl ==1.0.1.0
   - tdigest ==0.1
-  - tdigest-Chart ==0
-  - teardown ==0.1.0.1
+  - teardown ==0.3.0.0
   - template ==0.2.0.10
   - temporary ==1.2.1.1
   - temporary-rc ==1.2.0.3
-  - tensorflow ==0.1.0.2
-  - tensorflow-core-ops ==0.1.0.0
-  - tensorflow-opgen ==0.1.0.0
-  - tensorflow-ops ==0.1.0.0
-  - tensorflow-proto ==0.1.0.0
   - tensorflow-test ==0.1.0.0
   - termcolor ==0.2.0.0
   - terminal-progress-bar ==0.1.1.1
   - terminal-size ==0.3.2.1
-  - terminfo ==0.4.1.0
   - test-fixture ==0.5.1.0
   - test-framework ==0.8.1.1
   - test-framework-hunit ==0.3.0.2
   - test-framework-quickcheck2 ==0.3.0.4
   - test-framework-smallcheck ==0.2
   - test-framework-th ==0.2.4
-  - testing-feat ==0.4.0.3
-  - texmath ==0.9.4.4
+  - texmath ==0.10
   - text ==1.2.2.2
   - text-all ==0.4.1.1
   - text-binary ==0.2.1.1
@@ -2170,39 +2284,48 @@ default-package-overrides:
   - text-postgresql ==0.0.2.3
   - text-printer ==0.5
   - text-region ==0.3.0.0
-  - text-show ==3.6
-  - text-show-instances ==3.6
+  - text-short ==0.1.1
+  - text-show ==3.7
+  - text-show-instances ==3.6.2
   - text-zipper ==0.10.1
   - tfp ==1.0.0.2
   - tf-random ==0.5
   - th-abstraction ==0.2.6.0
-  - th-data-compat ==0.0.2.4
-  - th-desugar ==1.6
-  - these ==0.7.3
+  - th-data-compat ==0.0.2.5
+  - th-desugar ==1.7
+  - these ==0.7.4
   - th-expand-syns ==0.4.3.0
   - th-extras ==0.0.0.4
   - th-lift ==0.7.7
   - th-lift-instances ==0.1.11
   - th-orphans ==0.13.4
-  - thread-local-storage ==0.1.1
+  - thread-hierarchy ==0.3.0.0
+  - thread-local-storage ==0.1.2
   - threads ==0.5.1.5
-  - threepenny-editors ==0.4.1
+  - threads-extras ==0.1.0.2
+  - threepenny-editors ==0.5.6
   - threepenny-gui ==0.8.2.0
   - threepenny-gui-flexbox ==0.4.2
   - th-reify-compat ==0.0.1.3
   - th-reify-many ==0.1.8
+  - throttle-io-stream ==0.2.0.1
   - through-text ==0.1.0.0
   - throwable-exceptions ==0.1.0.9
+  - th-strict-compat ==0.1.0.1
   - th-to-exp ==0.0.1.1
   - thumbnail-plus ==1.0.5
   - th-utilities ==0.2.0.1
   - thyme ==0.3.5.5
-  - tidal ==0.9.5
+  - tibetan-utils ==0.1.1.4
+  - tidal ==0.9.6
+  - tidal-midi ==0.9.5.2
+  - tile ==0.3.0.0
   - time-compat ==0.1.0.3
   - timeit ==1.0.0.0
   - timelens ==0.2.0.2
   - time-lens ==0.4.0.1
   - time-locale-compat ==0.1.1.3
+  - time-locale-vietnamese ==1.0.0.0
   - timemap ==0.0.6
   - time-parsers ==0.1.2.0
   - timerep ==2.0.0.2
@@ -2213,49 +2336,51 @@ default-package-overrides:
   - tinytemplate ==0.1.2.0
   - titlecase ==1.0.1
   - tldr ==0.2.3
-  - tls ==1.3.11
-  - tls-debug ==0.4.4
+  - tls ==1.4.0
+  - tls-debug ==0.4.5
   - tls-session-manager ==0.0.0.2
+  - tmapchan ==0.0.3
+  - tmapmvar ==0.0.3
   - tmp-postgres ==0.1.1.1
   - token-bucket ==0.1.0.1
   - torrent ==10000.1.1
   - tostring ==0.2.1.1
-  - tracy ==0.1.4.0
   - transformers-base ==0.4.4
+  - transformers-bifunctors ==0.1
   - transformers-compat ==0.5.1.4
   - transformers-lift ==0.2.0.1
   - transient ==0.5.9.2
   - transient-universe ==0.4.6.1
   - traverse-with-class ==1.0.0.0
+  - tree-diff ==0.0.0.1
   - tree-fun ==0.8.1.0
   - tries ==0.0.4.2
-  - trifecta ==1.6.2.1
+  - trifecta ==1.7.1.1
   - triplesec ==0.1.2.0
   - true-name ==0.1.0.3
   - tsv2csv ==0.1.0.2
   - ttrie ==0.1.2.1
-  - tttool ==1.7.0.3
   - tuple ==0.3.0.2
   - tuples-homogenous-h98 ==0.1.1.0
   - tuple-th ==0.2.5
-  - turtle ==1.3.6
+  - turtle ==1.4.5
   - turtle-options ==0.1.0.4
   - twitter-conduit ==0.2.2.2
-  - twitter-feed ==0.2.0.11
   - twitter-types ==0.7.2.2
   - twitter-types-lens ==0.7.2
   - type-aligned ==0.9.6
   - type-assertions ==0.1.0.0
   - type-combinators ==0.2.4.3
+  - type-combinators-singletons ==0.1.0.0
   - TypeCompose ==0.9.12
-  - typed-process ==0.1.1
+  - typed-process ==0.2.0.0
   - type-fun ==0.1.1
   - type-hint ==0.1
   - type-level-integers ==0.0.1
   - type-level-kv-list ==1.1.0
   - type-level-numbers ==0.1.1.1
-  - type-list ==0.5.0.0
   - typelits-witnesses ==0.2.3.0
+  - type-of-html ==1.3.0.1
   - type-operators ==0.1.0.4
   - type-spec ==0.3.0.1
   - typography-geometry ==1.0.0.1
@@ -2263,9 +2388,10 @@ default-package-overrides:
   - tzdata ==0.1.20170320.0
   - ua-parser ==0.7.4.1
   - uglymemo ==0.1.0.1
-  - unbound ==0.5.1
+  - unagi-chan ==0.4.0.0
   - unbounded-delays ==0.1.1.0
   - unbound-generics ==0.3.1
+  - unboxed-ref ==0.4.0.0
   - uncertain ==0.3.1.0
   - unexceptionalio ==0.3.0
   - unfoldable ==0.9.4
@@ -2281,8 +2407,6 @@ default-package-overrides:
   - Unique ==0.4.7.1
   - unique ==0
   - unit-constraint ==0.0.0
-  - units ==2.4
-  - units-defs ==2.0.1.1
   - units-parser ==0.1.1
   - universe ==1.0
   - universe-base ==1.0.2.1
@@ -2290,21 +2414,25 @@ default-package-overrides:
   - universe-instances-extended ==1.0.0.1
   - universe-instances-trans ==1.0.0.1
   - universe-reverse-instances ==1.0
+  - universum ==1.0.0
   - unix-bytestring ==0.3.7.3
-  - unix-compat ==0.4.3.1
+  - unix-compat ==0.5.0.1
   - unix-time ==0.3.7
-  - unliftio ==0.1.1.0
+  - unliftio ==0.2.0.0
   - unliftio-core ==0.1.0.0
   - unlit ==0.4.0.0
   - unordered-containers ==0.2.8.0
+  - unordered-intmap ==0.1.0.0
   - unsafe ==0.0
-  - uri-bytestring ==0.2.3.3
+  - uri-bytestring ==0.3.0.1
   - uri-bytestring-aeson ==0.1.0.4
   - uri-encode ==1.5.0.5
-  - uri-templater ==0.2.2.0
+  - uri-templater ==0.3.1.0
   - url ==2.1.3
-  - urlpath ==5.0.0.1
+  - urlpath ==7.0.1
+  - userid ==0.1.3.1
   - users ==0.5.0.0
+  - users-persistent ==0.5.0.2
   - users-postgresql-simple ==0.5.0.2
   - users-test ==0.5.0.1
   - utf8-light ==0.4.2
@@ -2312,12 +2440,21 @@ default-package-overrides:
   - utility-ht ==0.0.14
   - uuid ==1.3.13
   - uuid-types ==1.0.3
-  - uu-interleaved ==0.2.0.0
-  - uu-parsinglib ==2.9.1.1
   - vado ==0.0.9
   - validate-input ==0.4.0.0
-  - validation ==0.5.5
+  - validation ==0.6.2
   - validationt ==0.2.0.0
+  - validity ==0.4.0.2
+  - validity-aeson ==0.1.0.0
+  - validity-bytestring ==0.2.0.0
+  - validity-containers ==0.2.0.0
+  - validity-path ==0.2.0.2
+  - validity-scientific ==0.1.0.0
+  - validity-text ==0.2.0.0
+  - validity-time ==0.1.0.0
+  - validity-unordered-containers ==0.1.0.0
+  - validity-uuid ==0.0.0.0
+  - validity-vector ==0.1.0.0
   - varying ==0.7.0.3
   - vault ==0.3.0.7
   - vcswrapper ==0.1.6
@@ -2325,22 +2462,26 @@ default-package-overrides:
   - vector-algorithms ==0.7.0.1
   - vector-binary-instances ==0.2.3.5
   - vector-buffer ==0.4.1
+  - vector-builder ==0.3.4.1
+  - vector-fftw ==0.1.3.8
   - vector-instances ==3.4
   - vector-mmap ==0.0.3
-  - vector-sized ==0.5.1.0
-  - vector-space ==0.10.4
+  - vector-sized ==0.6.1.0
+  - vector-space ==0.12
   - vector-split ==1.0.0.2
   - vector-th-unbox ==0.2.1.6
   - vectortiles ==1.2.0.6
   - verbosity ==0.2.3.0
-  - versions ==3.1.1
+  - versions ==3.3.1
   - vhd ==0.2.2
   - ViennaRNAParser ==1.3.3
   - viewprof ==0.0.0.12
-  - vinyl ==0.5.3
-  - vinyl-utils ==0.3.0.0
+  - vinyl ==0.7.0
+  - vivid ==0.3.0.2
+  - vivid-osc ==0.3.0.0
+  - vivid-supercollider ==0.3.0.0
   - void ==0.7.2
-  - vty ==5.16
+  - vty ==5.19
   - wai ==3.2.1.1
   - wai-app-static ==3.1.6.1
   - wai-cli ==0.1.1
@@ -2355,31 +2496,26 @@ default-package-overrides:
   - wai-middleware-caching-lru ==0.1.0.0
   - wai-middleware-caching-redis ==0.2.0.0
   - wai-middleware-consul ==0.1.0.2
-  - wai-middleware-content-type ==0.5.1
   - wai-middleware-crowd ==0.1.4.2
   - wai-middleware-metrics ==0.2.4
-  - wai-middleware-rollbar ==0.4.0
+  - wai-middleware-prometheus ==0.3.0
+  - wai-middleware-rollbar ==0.8.0
   - wai-middleware-static ==0.8.1
   - wai-middleware-throttle ==0.2.2.0
-  - wai-middleware-verbs ==0.3.2
-  - wai-predicates ==0.9.0
-  - wai-route ==0.3.1.1
-  - wai-routes ==0.10.0
+  - wai-predicates ==0.10.0
+  - wai-route ==0.3.1.2
   - wai-routing ==0.13.0
   - wai-session ==0.3.2
   - wai-session-postgresql ==0.2.1.2
   - wai-slack-middleware ==0.2.0
-  - waitra ==0.0.4.0
   - wai-transformers ==0.0.7
   - wai-websockets ==3.0.1.1
   - warp ==3.2.13
   - warp-tls ==3.2.4
   - wave ==0.1.5
-  - wavefront-obj ==0.1.0.1
+  - wavefront ==0.7.1.1
   - webdriver ==0.8.5
   - webdriver-angular ==0.1.11
-  - webkitgtk3 ==0.14.2.1
-  - webkitgtk3-javascriptcore ==0.14.2.1
   - webpage ==0.0.5
   - web-plugins ==0.2.9
   - web-routes ==0.27.12
@@ -2389,23 +2525,21 @@ default-package-overrides:
   - web-routes-th ==0.22.6.2
   - web-routes-wai ==0.24.3
   - webrtc-vad ==0.1.0.3
-  - websockets ==0.10.0.0
-  - websockets-rpc ==0.4.0
-  - websockets-simple ==0.0.2
+  - websockets ==0.12.2.0
+  - websockets-rpc ==0.6.0
+  - websockets-simple ==0.0.6.3
   - websockets-snap ==0.10.2.4
   - weeder ==0.1.9
   - weigh ==0.0.7
+  - wide-word ==0.1.0.5
   - wikicfp-scraper ==0.1.0.9
   - wild-bind ==0.1.0.3
-  - wild-bind-indicator ==0.1.0.1
-  - wild-bind-task-x11 ==0.1.0.1
   - wild-bind-x11 ==0.1.0.7
-  - Win32 ==2.3.1.1
-  - Win32-extras ==0.2.0.1
+  - Win32 ==2.5.4.1
   - Win32-notify ==0.3.0.3
   - wire-streams ==0.1.1.0
   - withdependencies ==0.2.4.1
-  - witherable ==0.1.3.4
+  - witherable ==0.2
   - with-location ==0.1.0
   - witness ==0.4
   - wizards ==1.0.2
@@ -2418,9 +2552,12 @@ default-package-overrides:
   - word24 ==2.0.1
   - word8 ==0.1.3
   - word-trie ==0.3.0
+  - word-wrap ==0.4.1
   - Workflow ==0.8.3
   - wrap ==0.0.0
-  - wreq ==0.5.0.1
+  - wrecker ==1.2.3.0
+  - wreq ==0.5.1.0
+  - wreq-stringless ==0.5.1.0
   - writer-cps-full ==0.1.0.0
   - writer-cps-lens ==0.1.0.1
   - writer-cps-morph ==0.1.0.2
@@ -2435,22 +2572,24 @@ default-package-overrides:
   - x509-system ==1.6.6
   - x509-validation ==1.6.9
   - Xauth ==0.1
-  - xdcc ==1.1.4
   - xdg-basedir ==0.2.2
-  - xeno ==0.2
+  - xeno ==0.3.2
   - xenstore ==0.1.1
   - xhtml ==3000.2.2
+  - xls ==0.1.0
   - xlsx ==0.6.0
   - xlsx-tabular ==0.2.2
   - xml ==1.3.14
   - xml-basic ==0.1.2
-  - xml-conduit ==1.5.1
+  - xml-conduit ==1.7.0
   - xml-conduit-parse ==0.3.1.2
   - xml-conduit-writer ==0.1.1.2
   - xmlgen ==0.6.2.1
   - xml-hamlet ==0.4.1.1
+  - xmlhtml ==0.2.5.2
   - xml-html-qq ==0.1.0.1
   - xml-indexed-cursor ==0.1.1.0
+  - xml-isogen ==0.2.1
   - xml-lens ==0.1.6.3
   - xml-picklers ==0.3.6
   - xml-to-json ==2.0.1
@@ -2461,20 +2600,20 @@ default-package-overrides:
   - xmonad-extras ==0.13.2
   - xss-sanitize ==0.3.5.7
   - xturtle ==0.2.0.0
-  - yackage ==0.8.1
-  - yahoo-finance-api ==0.2.0.3
+  - xxhash ==0.0.2
+  - xxhash-ffi ==0.2.0.0
   - yaml ==0.8.25
-  - Yampa ==0.10.6.2
+  - Yampa ==0.10.7
   - YampaSynth ==0.2
+  - yeshql ==3.0.1.3
   - yesod ==1.4.5
+  - yesod-alerts ==0.1.1.0
   - yesod-auth ==1.4.21
-  - yesod-auth-account ==1.4.3
   - yesod-auth-basic ==0.1.0.2
   - yesod-auth-fb ==1.8.1
   - yesod-auth-hashdb ==1.6.2
-  - yesod-bin ==1.5.2.6
   - yesod-core ==1.4.37.2
-  - yesod-default ==1.2.0
+  - yesod-csp ==0.2.4.0
   - yesod-eventsource ==1.4.1
   - yesod-fb ==0.4.0
   - yesod-form ==1.4.16
@@ -2482,11 +2621,9 @@ default-package-overrides:
   - yesod-form-richtext ==0.1.0.2
   - yesod-gitrepo ==0.2.1.0
   - yesod-gitrev ==0.1.0.0
-  - yesod-job-queue ==0.3.0.4
-  - yesod-markdown ==0.11.4
   - yesod-newsfeed ==1.6
   - yesod-persistent ==1.4.3
-  - yesod-recaptcha2 ==0.1.0.1
+  - yesod-recaptcha2 ==0.2.3
   - yesod-sitemap ==1.4.0.1
   - yesod-static ==1.5.3.1
   - yesod-static-angular ==0.1.8
@@ -2494,26 +2631,27 @@ default-package-overrides:
   - yesod-test ==1.5.8
   - yesod-websockets ==0.2.6
   - yes-precure5-command ==5.5.3
-  - yi-core ==0.14.1
-  - yi-frontend-vty ==0.14.1
-  - yi-fuzzy-open ==0.14.1
-  - yi-ireader ==0.14.1
-  - yi-keymap-cua ==0.14.1
-  - yi-keymap-emacs ==0.14.1
-  - yi-keymap-vim ==0.14.1
-  - yi-language ==0.14.1
-  - yi-misc-modes ==0.14.1
-  - yi-mode-haskell ==0.14.1
-  - yi-mode-javascript ==0.14.1
-  - yi-rope ==0.9
-  - yi-snippet ==0.14.1
+  - yi-core ==0.17.1
+  - yi-frontend-vty ==0.17.1
+  - yi-fuzzy-open ==0.17.1
+  - yi-ireader ==0.17.1
+  - yi-keymap-cua ==0.17.1
+  - yi-keymap-emacs ==0.17.1
+  - yi-keymap-vim ==0.17.1
+  - yi-language ==0.17.1
+  - yi-misc-modes ==0.17.1
+  - yi-mode-haskell ==0.17.1
+  - yi-mode-javascript ==0.17.1
+  - yi-rope ==0.10
+  - yi-snippet ==0.17.1
   - yjsvg ==0.2.0.1
   - yjtools ==0.9.18
   - yoga ==0.0.0.2
   - youtube ==0.2.1.1
   - zero ==0.1.4
-  - zeromq4-haskell ==0.6.7
-  - zip ==0.1.11
+  - zeromq4-haskell ==0.7.0
+  - zim-parser ==0.2.1.0
+  - zip ==0.2.0
   - zip-archive ==0.3.1.1
   - zippers ==0.2.4
   - ziptastic-client ==0.3.0.3
@@ -2521,7 +2659,7 @@ default-package-overrides:
   - zlib ==0.6.1.2
   - zlib-bindings ==0.1.1.5
   - zlib-lens ==0.1.2.1
-  - zm ==0.2.4
+  - zm ==0.3.2
   - zot ==0.0.3
   - ztail ==1.2
 
