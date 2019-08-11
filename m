From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] hackage2nix: update list of broken builds
Date: Sun, 11 Aug 2019 08:25:19 +0000
Message-ID: <66468.patch.79a149e05174@nixpkgs.nixlore.dev>
In-Reply-To: <66468@nixpkgs.nixlore.dev>
References: <66468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66468/commits/79a149e0517405c0174b7176faf5ae2c12b5226a
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix.yaml            | 681 +++++++++++++-----
 1 file changed, 499 insertions(+), 182 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index c3e11d20efc1..a8f462571f0f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2771,7 +2771,6 @@ broken-packages:
   - acme-stringly-typed
   - acme-zalgo
   - acme-zero
-  - acousticbrainz-client
   - ActionKid
   - activehs
   - activehs-base
@@ -2815,6 +2814,7 @@ broken-packages:
   - aeson-t
   - aeson-tiled
   - aeson-typescript
+  - affection
   - affine-invariant-ensemble-mcmc
   - afv
   - ag-pictgen
@@ -2849,6 +2849,7 @@ broken-packages:
   - AlgorithmW
   - align-text
   - AlignmentAlgorithms
+  - Allure
   - alms
   - alpha
   - alphachar
@@ -2865,6 +2866,146 @@ broken-packages:
   - amazon-emailer
   - amazon-emailer-client-snap
   - amazon-products
+  - amazonka
+  - amazonka-alexa-business
+  - amazonka-apigateway
+  - amazonka-application-autoscaling
+  - amazonka-appstream
+  - amazonka-appsync
+  - amazonka-athena
+  - amazonka-autoscaling
+  - amazonka-autoscaling-plans
+  - amazonka-batch
+  - amazonka-budgets
+  - amazonka-certificatemanager
+  - amazonka-certificatemanager-pca
+  - amazonka-cloud9
+  - amazonka-clouddirectory
+  - amazonka-cloudformation
+  - amazonka-cloudfront
+  - amazonka-cloudhsm
+  - amazonka-cloudhsmv2
+  - amazonka-cloudsearch
+  - amazonka-cloudsearch-domains
+  - amazonka-cloudtrail
+  - amazonka-cloudwatch
+  - amazonka-cloudwatch-events
+  - amazonka-cloudwatch-logs
+  - amazonka-codebuild
+  - amazonka-codecommit
+  - amazonka-codedeploy
+  - amazonka-codepipeline
+  - amazonka-codestar
+  - amazonka-cognito-identity
+  - amazonka-cognito-idp
+  - amazonka-cognito-sync
+  - amazonka-comprehend
+  - amazonka-config
+  - amazonka-connect
+  - amazonka-core
+  - amazonka-cost-explorer
+  - amazonka-cur
+  - amazonka-datapipeline
+  - amazonka-devicefarm
+  - amazonka-directconnect
+  - amazonka-discovery
+  - amazonka-dms
+  - amazonka-ds
+  - amazonka-dynamodb
+  - amazonka-dynamodb-dax
+  - amazonka-dynamodb-streams
+  - amazonka-ec2
+  - amazonka-ecr
+  - amazonka-ecs
+  - amazonka-efs
+  - amazonka-elasticache
+  - amazonka-elasticbeanstalk
+  - amazonka-elasticsearch
+  - amazonka-elastictranscoder
+  - amazonka-elb
+  - amazonka-elbv2
+  - amazonka-emr
+  - amazonka-fms
+  - amazonka-gamelift
+  - amazonka-glacier
+  - amazonka-glue
+  - amazonka-greengrass
+  - amazonka-guardduty
+  - amazonka-health
+  - amazonka-iam
+  - amazonka-importexport
+  - amazonka-inspector
+  - amazonka-iot
+  - amazonka-iot-analytics
+  - amazonka-iot-dataplane
+  - amazonka-iot-jobs-dataplane
+  - amazonka-kinesis
+  - amazonka-kinesis-analytics
+  - amazonka-kinesis-firehose
+  - amazonka-kinesis-video
+  - amazonka-kinesis-video-archived-media
+  - amazonka-kinesis-video-media
+  - amazonka-kms
+  - amazonka-lambda
+  - amazonka-lex-models
+  - amazonka-lex-runtime
+  - amazonka-lightsail
+  - amazonka-marketplace-analytics
+  - amazonka-marketplace-entitlement
+  - amazonka-marketplace-metering
+  - amazonka-mechanicalturk
+  - amazonka-mediaconvert
+  - amazonka-medialive
+  - amazonka-mediapackage
+  - amazonka-mediastore
+  - amazonka-mediastore-dataplane
+  - amazonka-migrationhub
+  - amazonka-ml
+  - amazonka-mobile
+  - amazonka-mq
+  - amazonka-opsworks
+  - amazonka-opsworks-cm
+  - amazonka-organizations
+  - amazonka-pinpoint
+  - amazonka-polly
+  - amazonka-pricing
+  - amazonka-rds
+  - amazonka-redshift
+  - amazonka-rekognition
+  - amazonka-resourcegroups
+  - amazonka-resourcegroupstagging
+  - amazonka-route53
+  - amazonka-route53-autonaming
+  - amazonka-route53-domains
+  - amazonka-s3
+  - amazonka-s3-streaming
+  - amazonka-sagemaker
+  - amazonka-sagemaker-runtime
+  - amazonka-sdb
+  - amazonka-secretsmanager
+  - amazonka-serverlessrepo
+  - amazonka-servicecatalog
+  - amazonka-ses
+  - amazonka-shield
+  - amazonka-sms
+  - amazonka-snowball
+  - amazonka-sns
+  - amazonka-sqs
+  - amazonka-ssm
+  - amazonka-stepfunctions
+  - amazonka-storagegateway
+  - amazonka-sts
+  - amazonka-support
+  - amazonka-swf
+  - amazonka-test
+  - amazonka-transcribe
+  - amazonka-translate
+  - amazonka-waf
+  - amazonka-waf-regional
+  - amazonka-workdocs
+  - amazonka-workmail
+  - amazonka-workspaces
+  - amazonka-xray
   - amby
   - AMI
   - ampersand
@@ -2891,11 +3032,22 @@ broken-packages:
   - anonymous-sums
   - anonymous-sums-tests
   - ansi-terminal-game
+  - ansigraph
   - antagonist
   - antfarm
   - anticiv
   - antigate
   - antimirov
+  - antiope-athena
+  - antiope-contract
+  - antiope-core
+  - antiope-dynamodb
+  - antiope-messages
+  - antiope-optparse-applicative
+  - antiope-s3
+  - antiope-sns
+  - antiope-sqs
+  - antiope-swf
   - antisplice
   - antlr-haskell
   - antlrc
@@ -2937,6 +3089,7 @@ broken-packages:
   - ApproxFun-hs
   - arb-fft
   - arbb-vm
+  - arbor-monad-logger
   - arbor-monad-metric
   - arbor-monad-metric-datadog
   - arbor-postgres
@@ -2960,6 +3113,7 @@ broken-packages:
   - arpack
   - array-forth
   - array-primops
+  - arraylist
   - ArrayRef
   - arrow-improve
   - arrow-list
@@ -2969,6 +3123,7 @@ broken-packages:
   - ArrowVHDL
   - artery
   - artifact
+  - asap
   - ascii-flatten
   - ascii-string
   - ascii-vector-avc
@@ -3003,7 +3158,6 @@ broken-packages:
   - atomic-primops-vector
   - atomo
   - ats-format
-  - ats-pkg
   - ats-setup
   - ats-storable
   - attic-schedule
@@ -3011,11 +3165,13 @@ broken-packages:
   - AttoJson
   - attoparsec-data
   - attoparsec-enumerator
+  - attoparsec-ip
   - attoparsec-iteratee
   - attoparsec-text
   - attoparsec-text-enumerator
   - attoparsec-time
   - attoparsec-trans
+  - attoparsec-uri
   - attosplit
   - Attrac
   - atuin
@@ -3048,6 +3204,7 @@ broken-packages:
   - aws-configuration-tools
   - aws-dynamodb-conduit
   - aws-dynamodb-streams
+  - aws-easy
   - aws-ec2
   - aws-ec2-knownhosts
   - aws-elastic-transcoder
@@ -3056,12 +3213,14 @@ broken-packages:
   - aws-kinesis-client
   - aws-kinesis-reshard
   - aws-lambda
+  - aws-lambda-runtime
   - aws-mfa-credentials
   - aws-performance-tests
   - aws-route53
   - aws-sdk
   - aws-sdk-text-converter
   - aws-sdk-xml-unordered
+  - aws-ses-easy
   - aws-sign4
   - aws-simple
   - aws-sns
@@ -3075,6 +3234,7 @@ broken-packages:
   - babylon
   - backblaze-b2-hs
   - backdropper
+  - backprop
   - backstop
   - backtracking-exceptions
   - backward-state
@@ -3104,7 +3264,6 @@ broken-packages:
   - base-feature-macros
   - base-generics
   - base-io-access
-  - base64-bytestring-type
   - base64-conduit
   - baserock-schema
   - BASIC
@@ -3146,7 +3305,6 @@ broken-packages:
   - bidirectionalization-combined
   - bidispec
   - bidispec-extras
-  - bifunctor
   - BiGUL
   - billboard-parser
   - billeksah-forms
@@ -3158,7 +3316,6 @@ broken-packages:
   - binary-ext
   - binary-file
   - binary-indexed-tree
-  - binary-instances
   - binary-protocol
   - binary-protocol-zmq
   - binary-streams
@@ -3204,9 +3361,7 @@ broken-packages:
   - Biobase
   - BiobaseBlast
   - BiobaseDotP
-  - BiobaseENA
   - BiobaseEnsembl
-  - BiobaseFasta
   - BiobaseFR3D
   - BiobaseHTTP
   - BiobaseHTTPTools
@@ -3215,9 +3370,7 @@ broken-packages:
   - BiobaseNewick
   - BiobaseTrainingData
   - BiobaseTurner
-  - BiobaseTypes
   - BiobaseVienna
-  - BiobaseXNA
   - biocore
   - biofasta
   - biofastq
@@ -3230,8 +3383,8 @@ broken-packages:
   - birch-beer
   - bird
   - BirdPP
+  - bisc
   - bisect-binary
-  - bishbosh
   - bit-array
   - bit-stream
   - bitcoin-hs
@@ -3245,11 +3398,13 @@ broken-packages:
   - bitstream
   - BitStringRandomMonad
   - bittorrent
-  - bitvec
+  - bitwise
   - bizzlelude
   - bizzlelude-js
   - bkr
   - bla
+  - blacktip
+  - blake2
   - blakesum
   - blakesum-demo
   - blas
@@ -3291,7 +3446,6 @@ broken-packages:
   - blunt
   - BNFC-meta
   - bno055-haskell
-  - board-games
   - bogre-banana
   - bolt
   - boltzmann-brain
@@ -3301,10 +3455,11 @@ broken-packages:
   - bookkeeper
   - bookkeeper-permissions
   - Bookshelf
+  - boolean-normal-forms
   - boolexpr
   - boombox
   - boomslang
-  - boots
+  - boots-app
   - borel
   - boring-window-switcher
   - bot
@@ -3350,13 +3505,15 @@ broken-packages:
   - buildbox-tools
   - buildwrapper
   - bullet
+  - bulletproofs
+  - bulmex
   - bumper
   - bunz
   - burnt-explorer
   - burst-detection
   - bus-pirate
-  - buster
   - Buster
+  - buster
   - buster-gtk
   - buster-network
   - butter
@@ -3392,6 +3549,7 @@ broken-packages:
   - cabal-dependency-licenses
   - cabal-dev
   - cabal-dir
+  - cabal-fmt
   - cabal-ghc-dynflags
   - cabal-ghci
   - cabal-graphdeps
@@ -3405,10 +3563,12 @@ broken-packages:
   - cabal-nirvana
   - cabal-progdeps
   - cabal-query
+  - cabal-rpm
   - cabal-setup
   - cabal-sort
   - cabal-src
   - cabal-test
+  - cabal-test-quickcheck
   - cabal-toolkit
   - cabal-upload
   - cabal2arch
@@ -3425,6 +3585,9 @@ broken-packages:
   - cabin
   - cabocha
   - cached
+  - cachix
+  - cachix-api
+  - cacophony
   - caffegraph
   - cairo-core
   - cake
@@ -3442,7 +3605,6 @@ broken-packages:
   - call-haskell-from-anything
   - camfort
   - campfire
-  - canon
   - canonical-filepath
   - canonical-json
   - canteven-http
@@ -3450,10 +3612,10 @@ broken-packages:
   - canteven-log
   - canteven-parsedate
   - cantor
+  - cantor-pairing
   - cao
   - cap
   - Capabilities
-  - capataz
   - capnp
   - capped-list
   - capri
@@ -3478,18 +3640,20 @@ broken-packages:
   - cash
   - cassandra-cql
   - Cassava
+  - cassava-conduit
   - cassette
   - cassy
+  - caster
   - castle
   - casui
   - catamorphism
   - Catana
   - catch-fd
   - categorical-algebra
-  - category
   - category-extras
   - category-traced
   - catnplus
+  - cautious-gen
   - cayley-client
   - CBOR
   - CC-delcont-alt
@@ -3514,6 +3678,7 @@ broken-packages:
   - cereal-ieee754
   - cereal-io-streams
   - cereal-plus
+  - cereal-streams
   - certificate
   - cf
   - cfipu
@@ -3534,8 +3699,8 @@ broken-packages:
   - chatwork
   - cheapskate-terminal
   - check-pvp
-  - checked
   - Checked
+  - checked
   - checkmate
   - chell
   - chell-hunit
@@ -3543,6 +3708,7 @@ broken-packages:
   - chessIO
   - chevalier-common
   - chiasma
+  - chiphunk
   - chitauri
   - Chitra
   - choose
@@ -3638,6 +3804,8 @@ broken-packages:
   - clustering
   - clustertools
   - clutterhs
+  - cmark-highlight
+  - cmark-patterns
   - cmark-sections
   - cmath
   - cmathml3
@@ -3674,6 +3842,7 @@ broken-packages:
   - collada-types
   - collapse-duplication
   - collapse-util
+  - collection-json
   - collections
   - collections-api
   - collections-base-instances
@@ -3733,12 +3902,13 @@ broken-packages:
   - concrete-typerep
   - concurrent-buffer
   - Concurrent-Cache
+  - concurrent-dns-cache
   - concurrent-machines
   - concurrent-state
   - Concurrential
   - ConcurrentUtils
-  - condor
   - Condor
+  - condor
   - condorcet
   - conductive-base
   - conductive-hsc3
@@ -3751,6 +3921,7 @@ broken-packages:
   - conduit-throttle
   - conduit-tokenize-attoparsec
   - conf
+  - confcrypt
   - conffmt
   - confide
   - config-parser
@@ -3773,9 +3944,7 @@ broken-packages:
   - constrained-category
   - constrained-dynamic
   - constrained-monads
-  - constraint
   - constraint-manip
-  - constraint-reflection
   - ConstraintKinds
   - constraints-emerge
   - constructive-algebra
@@ -3810,8 +3979,12 @@ broken-packages:
   - convert-annotation
   - convertible-ascii
   - convertible-text
+  - copilot
   - copilot-cbmc
+  - copilot-language
+  - copilot-libraries
   - copilot-sbv
+  - copilot-theorem
   - copr
   - COrdering
   - core
@@ -3838,7 +4011,6 @@ broken-packages:
   - cparsing
   - CPBrainfuck
   - cpio-conduit
-  - cpkg
   - cplusplus-th
   - cprng-aes-effect
   - cpuperf
@@ -3889,8 +4061,10 @@ broken-packages:
   - crypto-simple
   - cryptocompare
   - cryptoconditions
+  - cryptol
   - cryptsy-api
   - crystalfontz
+  - csa
   - cse-ghc-plugin
   - csg
   - CSPM-cspm
@@ -3913,7 +4087,6 @@ broken-packages:
   - curry-frontend
   - CurryDB
   - cursedcsv
-  - cursor-gen
   - curve25519
   - curves
   - custom-prelude
@@ -3924,9 +4097,10 @@ broken-packages:
   - dag
   - DAG-Tournament
   - Dangerous
-  - dao
   - Dao
+  - dao
   - dapi
+  - darcs
   - darcs-benchmark
   - darcs-beta
   - darcs-buildpackage
@@ -3959,6 +4133,7 @@ broken-packages:
   - data-fin
   - data-fin-simple
   - data-flagset
+  - data-interval
   - data-ivar
   - data-kiln
   - data-layer
@@ -3979,14 +4154,13 @@ broken-packages:
   - data-repr
   - data-result
   - data-rev
-  - data-rope
   - Data-Rope
+  - data-rope
   - data-rtuple
   - data-size
   - data-spacepart
   - data-standards
   - data-store
-  - data-stringmap
   - data-structure-inferrer
   - data-type
   - data-util
@@ -3997,6 +4171,7 @@ broken-packages:
   - datadog-tracing
   - datafix
   - dataflow
+  - DataIndex
   - datalog
   - datasets
   - DataTreeView
@@ -4081,8 +4256,10 @@ broken-packages:
   - deptrack-core
   - deptrack-devops
   - deptrack-dot
+  - dequeue
   - derangement
   - derivation-trees
+  - derive
   - derive-enumerable
   - derive-gadt
   - derive-IG
@@ -4103,6 +4280,7 @@ broken-packages:
   - dgim
   - dgs
   - dhall-check
+  - dhall-json
   - dhall-lsp-server
   - dhall-nix
   - dhall-to-cabal
@@ -4138,8 +4316,10 @@ broken-packages:
   - difftodo
   - digestive-bootstrap
   - digestive-foundation-lucid
+  - digestive-functors-happstack
   - digestive-functors-heist
   - digestive-functors-hsp
+  - digit
   - DigitalOcean
   - digitalocean-kzs
   - digraph
@@ -4161,6 +4341,7 @@ broken-packages:
   - dirtree
   - discogs-haskell
   - discord-gateway
+  - discord-haskell
   - discord-hs
   - discord-rest
   - discord-types
@@ -4203,6 +4384,7 @@ broken-packages:
   - djembe
   - djinn-th
   - dl-fedora
+  - dmcc
   - dmenu
   - dmenu-pkill
   - dmenu-pmount
@@ -4215,13 +4397,13 @@ broken-packages:
   - doc-review
   - doccheck
   - docidx
+  - docker
   - docker-build-cacher
   - dockercook
   - DocTest
   - doctest-discover-configurator
   - doctest-driver-gen
   - doctest-prop
-  - docusign-client
   - docusign-example
   - docvim
   - doi
@@ -4230,9 +4412,11 @@ broken-packages:
   - domain-auth
   - domplate
   - dot-linker
+  - dot2graphml
   - dotenv
   - dotfs
   - doublify-toolkit
+  - dovin
   - download-media-content
   - dozenal
   - dozens
@@ -4288,7 +4472,6 @@ broken-packages:
   - dwarfadt
   - dyckword
   - dynamic-cabal
-  - dynamic-graph
   - dynamic-object
   - dynamic-plot
   - dynamic-pp
@@ -4307,6 +4490,7 @@ broken-packages:
   - easyplot
   - ebeats
   - ebnf-bff
+  - ec2-unikernel
   - ecma262
   - ecu
   - eddie
@@ -4333,15 +4517,18 @@ broken-packages:
   - Eight-Ball-Pool-Hack-Cheats
   - either-list-functions
   - EitherT
+  - ekg-cloudwatch
   - ekg-elastic
   - ekg-elasticsearch
   - ekg-influxdb
   - ekg-log
+  - ekg-prometheus-adapter
   - ekg-push
   - ekg-rrd
   - elevator
   - elision
   - elm-websocket
+  - elsa
   - emacs-keys
   - email
   - email-header
@@ -4359,12 +4546,10 @@ broken-packages:
   - encoding-io
   - engine-io-growler
   - engine-io-snap
-  - engine-io-wai
   - engine-io-yesod
   - entangle
   - EntrezHTTP
   - entwine
-  - enum-text-rio
   - EnumContainers
   - enumerate
   - enumerate-function
@@ -4375,7 +4560,6 @@ broken-packages:
   - enumfun
   - EnumMap
   - enummapmap
-  - enummapset
   - enummapset-th
   - env-parser
   - envstatus
@@ -4427,6 +4611,7 @@ broken-packages:
   - ethereum-client-haskell
   - ethereum-merkle-patricia-db
   - eths-rlp
+  - euler-tour-tree
   - euphoria
   - eurofxref
   - Euterpea
@@ -4440,6 +4625,8 @@ broken-packages:
   - eventlog2html
   - EventSocket
   - eventsource-geteventstore-store
+  - eventsource-store-specs
+  - eventsource-stub-store
   - eventstore
   - every-bit-counts
   - exact-cover
@@ -4469,21 +4656,21 @@ broken-packages:
   - explicit-sharing
   - explore
   - exposed-containers
-  - expressions
   - expressions-z3
   - extcore
   - extemp
   - extended-categories
   - extensible-data
+  - extensible-effects-concurrent
   - Extra
   - extract-dependencies
   - extractelf
+  - extralife
   - ez-couch
   - ez3
   - f-ree-hack-cheats-free-v-bucks-generator
   - Facebook-Password-Hacker-Online-Latest-Version
   - faceted
-  - factory
   - Facts
   - factual-api
   - fadno
@@ -4509,9 +4696,18 @@ broken-packages:
   - FastxPipe
   - fathead-util
   - fault-tree
+  - fay
+  - fay-base
   - fay-builder
+  - fay-dom
+  - fay-geoposition
   - fay-hsx
+  - fay-jquery
+  - fay-ref
   - fay-simplejson
+  - fay-text
+  - fay-uri
+  - fay-websockets
   - fb-persistent
   - fbmessenger-api
   - fca
@@ -4524,6 +4720,7 @@ broken-packages:
   - fdo-trash
   - feature-flipper
   - feature-flipper-postgres
+  - fedora-haskell-tools
   - fedora-img-dl
   - fedora-packages
   - feed-cli
@@ -4546,7 +4743,6 @@ broken-packages:
   - ffmpeg-tutorials
   - ffunctor
   - fgl-extras-decompositions
-  - fib
   - fibon
   - ficketed
   - fields
@@ -4561,14 +4757,15 @@ broken-packages:
   - FileManipCompat
   - fileneglect
   - filepath-io-access
-  - filepather
   - FilePather
+  - filepather
   - Files
   - FileSystem
   - filesystem-conduit
   - filesystem-enumerator
   - filesystem-trees
   - fillit
+  - Fin
   - final-pretty-printer
   - Finance-Quote-Yahoo
   - Finance-Treasury
@@ -4583,8 +4780,8 @@ broken-packages:
   - first-and-last
   - firstify
   - FirstOrderTheory
-  - fishfood
   - fit
+  - fits-parse
   - fitsio
   - fix-parser-simple
   - fix-symbols-gitit
@@ -4593,6 +4790,7 @@ broken-packages:
   - fixed-point-vector-space
   - fixed-precision
   - fixed-storable-array
+  - fixed-timestep
   - fixed-vector-binary
   - fixed-vector-cborg
   - fixed-vector-cereal
@@ -4633,8 +4831,8 @@ broken-packages:
   - FM-SBLEX
   - fmark
   - FModExRaw
-  - fmt-for-rio
   - fn-extra
+  - focuslist
   - foldl-incremental
   - foldl-statistics
   - folds-common
@@ -4666,6 +4864,7 @@ broken-packages:
   - forth-hll
   - Fortnite-Hack-Cheats-Free-V-Bucks-Generator
   - fortran-src
+  - fortytwo
   - foscam-directory
   - foscam-filename
   - foscam-sort
@@ -4677,6 +4876,7 @@ broken-packages:
   - Fractaler
   - fractals
   - frag
+  - Frames
   - Frames-beam
   - Frames-dsv
   - Frames-map-reduce
@@ -4712,6 +4912,7 @@ broken-packages:
   - fresh
   - friday-devil
   - friday-scale-dct
+  - front
   - frown
   - frp-arduino
   - frpnow
@@ -4724,8 +4925,11 @@ broken-packages:
   - fsmActions
   - fsutils
   - fswait
+  - ft-generator
   - ftdi
   - FTGL-bytestring
+  - ftp-client
+  - ftp-client-conduit
   - ftp-conduit
   - FTPLine
   - ftshell
@@ -4746,9 +4950,9 @@ broken-packages:
   - FunGEn
   - Fungi
   - funion
+  - funnyprint
   - funpat
   - funsat
-  - fused-effects-exceptions
   - fusion
   - futun
   - future
@@ -4829,6 +5033,7 @@ broken-packages:
   - GeocoderOpenCage
   - geodetic
   - geodetic-types
+  - geojson
   - geojson-types
   - geolite-csv
   - geom2d
@@ -4839,7 +5044,6 @@ broken-packages:
   - getflag
   - GGg
   - ggtsTC
-  - gh-labeler
   - ghc-core-smallstep
   - ghc-datasize
   - ghc-dump-tree
@@ -4847,7 +5051,6 @@ broken-packages:
   - ghc-events-analyze
   - ghc-events-parallel
   - ghc-generic-instances
-  - ghc-heap-view
   - ghc-imported-from
   - ghc-instances
   - ghc-man-completion
@@ -4881,40 +5084,24 @@ broken-packages:
   - ghcprofview
   - ght
   - gi-cairo-again
-  - gi-dbusmenu
-  - gi-dbusmenugtk3
-  - gi-gdkx11
-  - gi-ggit
-  - gi-girepository
-  - gi-gst
-  - gi-gstaudio
-  - gi-gstbase
+  - gi-graphene
+  - gi-gsk
   - gi-gstpbutils
   - gi-gsttag
-  - gi-gstvideo
-  - gi-gtk
   - gi-gtk-declarative
   - gi-gtk-declarative-app-simple
-  - gi-gtk-hs
   - gi-gtkosxapplication
-  - gi-gtksource
   - gi-handy
   - gi-notify
-  - gi-ostree
-  - gi-pangocairo
   - gi-poppler
-  - gi-secret
-  - gi-soup
-  - gi-vte
   - gi-wnck
-  - gi-xlib
   - giak
   - Gifcurry
-  - ginger
   - ginsu
   - gipeda
-  - gist
+  - giphy-api
   - GiST
+  - gist
   - git-checklist
   - git-config
   - git-date
@@ -4925,9 +5112,7 @@ broken-packages:
   - git-remote-ipfs
   - git-repair
   - git-sanity
-  - git-vogue
   - gitdo
-  - github
   - github-backup
   - github-data
   - github-tools
@@ -4941,6 +5126,7 @@ broken-packages:
   - gitlib-s3
   - gitlib-utils
   - gitson
+  - givegif
   - glade
   - gladexml-accessor
   - glapp
@@ -4987,9 +5173,11 @@ broken-packages:
   - google-drive
   - google-html5-slide
   - google-mail-filters
+  - google-maps-geocoding
   - google-oauth2
   - google-oauth2-easy
   - google-search
+  - google-static-maps
   - google-translate
   - GoogleCodeJam
   - GoogleDirections
@@ -5011,6 +5199,7 @@ broken-packages:
   - GotoT-transformers
   - gotta-go-fast
   - gpah
+  - GPipe
   - GPipe-Collada
   - GPipe-Examples
   - GPipe-GLFW
@@ -5019,6 +5208,8 @@ broken-packages:
   - gps2htmlReport
   - GPX
   - gpx-conduit
+  - grab
+  - grab-form
   - graceful
   - graflog
   - Grafos
@@ -5053,8 +5244,11 @@ broken-packages:
   - graphics-formats-collada
   - graphicsFormats
   - graphicstools
-  - graphql-w-persistent
+  - graphite
+  - graphql
+  - graphql-api
   - graphtype
+  - graphviz
   - graql
   - grasp
   - gray-code
@@ -5075,6 +5269,7 @@ broken-packages:
   - group-with
   - growler
   - GrowlNotify
+  - grpc-api-etcd
   - grpc-etcd-client
   - gruff
   - gruff-examples
@@ -5086,8 +5281,6 @@ broken-packages:
   - GTALib
   - gtfs
   - gtk-serialized-event
-  - gtk-sni-tray
-  - gtk-strut
   - gtk-toy
   - gtk2hs-hello
   - gtk2hs-rpn
@@ -5160,12 +5353,15 @@ broken-packages:
   - hahp
   - haiji
   - hail
+  - hailgun
   - hailgun-send
+  - hailgun-simple
   - hairy
   - hakaru
   - hakismet
   - hakka
   - hako
+  - hakyll
   - hakyll-agda
   - hakyll-blaze-templates
   - hakyll-contrib
@@ -5175,9 +5371,15 @@ broken-packages:
   - hakyll-contrib-links
   - hakyll-convert
   - hakyll-dhall
+  - hakyll-dir-list
+  - hakyll-favicon
   - hakyll-filestore
+  - hakyll-images
   - hakyll-ogmarkup
   - hakyll-R
+  - hakyll-sass
+  - hakyll-series
+  - hakyll-shakespeare
   - hakyll-shortcode
   - hakyll-shortcut-links
   - halberd
@@ -5223,20 +5425,25 @@ broken-packages:
   - happstack-data
   - happstack-dlg
   - happstack-facebook
+  - happstack-fastcgi
   - happstack-fay
   - happstack-fay-ajax
   - happstack-foundation
   - happstack-hamlet
   - happstack-heist
   - happstack-helpers
+  - happstack-hsp
   - happstack-hstringtemplate
   - happstack-ixset
   - happstack-jmacro
   - happstack-lite
   - happstack-monad-peel
   - happstack-plugins
+  - happstack-server
+  - happstack-server-tls
   - happstack-server-tls-cryptonite
   - happstack-state
+  - happstack-static-routing
   - happstack-util
   - happstack-yui
   - happy-meta
@@ -5266,6 +5473,7 @@ broken-packages:
   - Haschoo
   - HasGP
   - hash
+  - hash-store
   - hashable-extras
   - hashable-generics
   - hashabler
@@ -5292,7 +5500,6 @@ broken-packages:
   - haskell-cnc
   - haskell-coffee
   - haskell-compression
-  - haskell-conll
   - haskell-course-preludes
   - haskell-disque
   - haskell-eigen-util
@@ -5301,6 +5508,7 @@ broken-packages:
   - haskell-generate
   - haskell-go-checkers
   - haskell-holes-th
+  - haskell-import-graph
   - haskell-in-space
   - haskell-kubernetes
   - haskell-lsp-client
@@ -5322,7 +5530,6 @@ broken-packages:
   - haskell-src-exts-prisms
   - haskell-src-exts-qq
   - haskell-src-exts-sc
-  - haskell-src-exts-simple
   - haskell-src-meta-mwotton
   - haskell-stack-trace-plugin
   - haskell-token-utils
@@ -5366,6 +5573,8 @@ broken-packages:
   - haskelldb-th
   - haskelldb-wx
   - HaskellLM
+  - HaskellNet
+  - HaskellNet-SSL
   - HaskellNN
   - Haskelloids
   - haskellscrabble
@@ -5408,6 +5617,7 @@ broken-packages:
   - haskus-system-build
   - haskus-utils
   - haskus-utils-compat
+  - haskus-utils-variant
   - haskus-web
   - haslo
   - hasloGUI
@@ -5415,7 +5625,6 @@ broken-packages:
   - hasql-backend
   - hasql-class
   - hasql-cursor-query
-  - hasql-cursor-transaction
   - hasql-dynamic-statements
   - hasql-generic
   - hasql-implicits
@@ -5438,7 +5647,6 @@ broken-packages:
   - HaTeX-qq
   - hats
   - hatt
-  - haven
   - haverer
   - HaVSA
   - hawitter
@@ -5480,8 +5688,8 @@ broken-packages:
   - hdaemonize-buildfix
   - hdbc-aeson
   - HDBC-mysql
-  - hdbc-postgresql-hstore
   - HDBC-postgresql-hstore
+  - hdbc-postgresql-hstore
   - hdbi
   - hdbi-conduit
   - hdbi-postgresql
@@ -5503,14 +5711,14 @@ broken-packages:
   - heartbeat-streams
   - heatitup
   - heatitup-complete
+  - heavy-logger-amazon
   - hecc
   - heckle
   - hedgehog-checkers
   - hedgehog-checkers-lens
   - hedgehog-classes
-  - hedgehog-fn
   - hedgehog-gen-json
-  - hedgehog-quickcheck
+  - hedgehog-generic
   - Hedi
   - hedis-config
   - hedis-pile
@@ -5569,6 +5777,7 @@ broken-packages:
   - hexquote
   - hext
   - heyefi
+  - heyting-algebras
   - hF2
   - hfann
   - hfd
@@ -5593,6 +5802,7 @@ broken-packages:
   - hgis
   - hgithub
   - HGL
+  - hgmp
   - hgom
   - hgopher
   - HGraphStorage
@@ -5601,7 +5811,6 @@ broken-packages:
   - hgrib
   - hharp
   - HHDL
-  - hi-file-parser
   - hi3status
   - hiccup
   - hichi
@@ -5614,6 +5823,7 @@ broken-packages:
   - hierarchy
   - hiernotify
   - Hieroglyph
+  - higgledy
   - HiggsSet
   - higherorder
   - highjson
@@ -5631,6 +5841,7 @@ broken-packages:
   - hinstaller
   - hint-server
   - hinter
+  - hinterface
   - hinvaders
   - hinze-streams
   - hipbot
@@ -5658,7 +5869,6 @@ broken-packages:
   - hjsonschema
   - hjugement-cli
   - HJVM
-  - hkgr
   - hlatex
   - hlbfgsb
   - hlcm
@@ -5667,6 +5877,7 @@ broken-packages:
   - HLearn-classification
   - HLearn-datastructures
   - HLearn-distributions
+  - hledger-api
   - hledger-chart
   - hledger-flow
   - hledger-irr
@@ -5676,14 +5887,16 @@ broken-packages:
   - hlibfam
   - HList
   - HListPP
-  - hlogger
+  - hlivy
   - HLogger
+  - hlogger
   - hlongurl
   - hls
   - hlwm
   - hly
   - hmark
   - hmarkup
+  - hmatrix-backprop
   - hmatrix-banded
   - hmatrix-mmap
   - hmatrix-morpheus
@@ -5691,6 +5904,7 @@ broken-packages:
   - hmatrix-sparse
   - hmatrix-static
   - hmatrix-sundials
+  - hmatrix-svdlibc
   - hmatrix-syntax
   - hmatrix-tests
   - hmeap
@@ -5698,8 +5912,8 @@ broken-packages:
   - hmenu
   - hmep
   - hmk
-  - hmm
   - HMM
+  - hmm
   - hmm-hmatrix
   - hmm-lapack
   - hMollom
@@ -5707,6 +5921,10 @@ broken-packages:
   - Hmpf
   - hmt-diagrams
   - hmumps
+  - hnetcdf
+  - hnix
+  - hnix-store-core
+  - hnix-store-remote
   - HNM
   - hnormalise
   - ho-rewriting
@@ -5755,6 +5973,7 @@ broken-packages:
   - hoovie
   - hopencc
   - hopencl
+  - hopenpgp-tools
   - hopfield
   - hoppy-docs
   - hoppy-generator
@@ -5773,7 +5992,9 @@ broken-packages:
   - hp2any-core
   - hp2any-graph
   - hp2any-manager
+  - hpack
   - hpack-convert
+  - hpack-dhall
   - hpaco
   - hpaco-lib
   - hpage
@@ -5788,12 +6009,14 @@ broken-packages:
   - hpdft
   - hpg
   - HPi
+  - hpio
   - hplaylist
   - HPlot
   - hpodder
   - HPong
   - hpqtypes
   - hpqtypes-extras
+  - hprotoc
   - hprotoc-fork
   - hprox
   - hps
@@ -5808,8 +6031,8 @@ broken-packages:
   - hR
   - hranker
   - HRay
-  - hricket
   - Hricket
+  - hricket
   - hriemann
   - HROOT
   - HROOT-core
@@ -5856,6 +6079,7 @@ broken-packages:
   - hsbencher
   - hsbencher-codespeed
   - hsbencher-fusion
+  - hsc2hs
   - hsc3-auditor
   - hsc3-cairo
   - hsc3-data
@@ -5981,6 +6205,7 @@ broken-packages:
   - hsx
   - hsx-jmacro
   - hsx-xhtml
+  - hsx2hs
   - hsXenCtrl
   - HsYAML-aeson
   - hsyscall
@@ -5999,6 +6224,8 @@ broken-packages:
   - html-kure
   - html-rules
   - html-tokenizer
+  - htoml
+  - htoml-megaparsec
   - hts
   - htsn
   - htsn-import
@@ -6006,10 +6233,10 @@ broken-packages:
   - http-client-auth
   - http-client-lens
   - http-client-request-modifiers
+  - http-client-restricted
   - http-client-session
   - http-client-streams
   - http-conduit-browser
-  - http-conduit-downloader
   - http-directory
   - http-dispatch
   - http-download
@@ -6017,7 +6244,6 @@ broken-packages:
   - http-grammar
   - http-kinder
   - http-monad
-  - http-pony
   - http-pony-serve-wai
   - http-proxy
   - http-querystring
@@ -6026,7 +6252,6 @@ broken-packages:
   - http-streams
   - http-wget
   - http2-client-grpc
-  - http2-grpc-types
   - https-everywhere-rules
   - https-everywhere-rules-raw
   - httpspec
@@ -6051,7 +6276,6 @@ broken-packages:
   - hunspell-hs
   - hunt-searchengine
   - hunt-server
-  - hup
   - hurdle
   - hurriyet
   - husk-scheme
@@ -6063,6 +6287,7 @@ broken-packages:
   - hVOIDP
   - hw-balancedparens
   - hw-bits
+  - hw-ci-assist
   - hw-dsv
   - hw-dump
   - hw-eliasfano
@@ -6102,8 +6327,8 @@ broken-packages:
   - hybrid
   - hydra-hs
   - hydra-print
-  - hydrogen
   - Hydrogen
+  - hydrogen
   - hydrogen-cli
   - hydrogen-cli-args
   - hydrogen-data
@@ -6135,6 +6360,7 @@ broken-packages:
   - ical
   - iCalendar
   - IcoGrid
+  - iconv-typed
   - ide-backend
   - ide-backend-common
   - ide-backend-server
@@ -6180,7 +6406,6 @@ broken-packages:
   - imap
   - imapget
   - imbib
-  - imgur
   - imgurder
   - imj-animation
   - imj-base
@@ -6192,6 +6417,7 @@ broken-packages:
   - imperative-edsl
   - imperative-edsl-vhdl
   - ImperativeHaskell
+  - impl
   - implicit-logging
   - implicit-params
   - importify
@@ -6218,11 +6444,11 @@ broken-packages:
   - InfixApplicative
   - inflist
   - informative
+  - ini-qq
   - inilist
   - inject-function
   - inline-java
   - inserts
-  - inspection-proxy
   - inspector-wrecker
   - instana-haskell-trace-sdk
   - instant-aeson
@@ -6251,11 +6477,13 @@ broken-packages:
   - invertible-hlist
   - io-capture
   - io-reactive
+  - ion
   - IOR
   - IORefCAS
   - iostring
   - iothread
   - iotransaction
+  - ip
   - ip2location
   - ip2proxy
   - ipatch
@@ -6297,7 +6525,16 @@ broken-packages:
   - iterIO
   - iterio-server
   - ivor
+  - ivory
+  - ivory-backend-c
   - ivory-bitdata
+  - ivory-eval
+  - ivory-examples
+  - ivory-hw
+  - ivory-opts
+  - ivory-quickcheck
+  - ivory-serialize
+  - ivory-stdlib
   - ivy-web
   - ixdopp
   - ixmonad
@@ -6305,8 +6542,8 @@ broken-packages:
   - iyql
   - j2hs
   - jack-bindings
-  - jackminimix
   - JackMiniMix
+  - jackminimix
   - jacobi-roots
   - jaeger-flamegraph
   - jail
@@ -6320,10 +6557,10 @@ broken-packages:
   - java-character
   - java-reflect
   - javascript-extras
-  - javasf
   - Javasf
-  - javav
+  - javasf
   - Javav
+  - javav
   - jbi
   - jcdecaux-vls
   - Jdh
@@ -6344,6 +6581,7 @@ broken-packages:
   - join-api
   - joinlist
   - jonathanscard
+  - jose
   - jpeg
   - js-good-parts
   - jsaddle-hello
@@ -6351,7 +6589,6 @@ broken-packages:
   - jsaddle-wkwebview
   - JsContracts
   - jsmw
-  - json-api
   - json-api-lib
   - json-ast-json-encoder
   - json-ast-quickcheck
@@ -6376,7 +6613,6 @@ broken-packages:
   - JSONb
   - jsonextfilter
   - JsonGrammar
-  - jsonpath
   - jsonresume
   - jsonrpc-conduit
   - jsons-to-schema
@@ -6388,6 +6624,7 @@ broken-packages:
   - judge
   - judy
   - juicy-gcode
+  - JuicyPixels-blp
   - JuicyPixels-canvas
   - JunkDB
   - JunkDB-driver-gdbm
@@ -6404,8 +6641,8 @@ broken-packages:
   - kademlia
   - kafka-client
   - kaleidoscope
-  - kalman
   - Kalman
+  - kalman
   - kangaroo
   - kansas-lava
   - kansas-lava-cores
@@ -6413,14 +6650,15 @@ broken-packages:
   - kansas-lava-shake
   - karakuri
   - karps
-  - katip-datadog
   - katip-elasticsearch
-  - katip-logzio
+  - katip-kafka
   - katip-rollbar
   - katip-scalyr-scribe
   - katip-syslog
   - katt
+  - katydid
   - kawaii
+  - kawhi
   - kd-tree
   - kdesrc-build-extra
   - keccak
@@ -6446,6 +6684,7 @@ broken-packages:
   - keyring
   - keysafe
   - keystore
+  - keyvaluehash
   - keyword-args
   - khph
   - kicad-data
@@ -6453,7 +6692,6 @@ broken-packages:
   - kickchan
   - kif-parser
   - kit
-  - kleene
   - kmeans-par
   - kmeans-vector
   - kmp-dfa
@@ -6462,6 +6700,7 @@ broken-packages:
   - knit-haskell
   - knots
   - koellner-phonetic
+  - kontra-config
   - korfu
   - kqueue
   - krapsh
@@ -6474,6 +6713,7 @@ broken-packages:
   - kubernetes-client-core
   - kure
   - kure-your-boilerplate
+  - kurita
   - KyotoCabinet
   - l-bfgs-b
   - L-seed
@@ -6525,7 +6765,6 @@ broken-packages:
   - LambdaShell
   - lambdatex
   - lambdatwit
-  - Lambdaya
   - lambdaya-bus
   - lambdiff
   - lame
@@ -6591,11 +6830,11 @@ broken-packages:
   - lazy-hash-cache
   - lazy-io-streams
   - lazyarray
+  - lazyboy
   - lazyset
   - LazyVault
   - ld-intervals
   - lda
-  - ldap-client
   - ldapply
   - ldif
   - leaf
@@ -6671,13 +6910,15 @@ broken-packages:
   - limp-cbc
   - linda
   - linden
-  - line-drawing
+  - line-bot-sdk
   - linear-algebra-cblas
   - linear-circuit
   - linear-code
   - linear-maps
   - linear-opengl
+  - linear-socket
   - linear-vect
+  - linearEqSolver
   - linearmap-category
   - linearscan
   - linearscan-hoopl
@@ -6688,6 +6929,7 @@ broken-packages:
   - linkcore
   - linked-list-with-iterator
   - linkedhashmap
+  - linode
   - linode-v4
   - linux-blkid
   - linux-cgroup
@@ -6710,10 +6952,12 @@ broken-packages:
   - list-t-html-parser
   - list-t-http-client
   - list-t-text
+  - list-witnesses
   - list-zipper
   - listenbrainz-client
   - listlike-instances
   - ListT
+  - liszt
   - lit
   - literals
   - live-sequencer
@@ -6798,6 +7042,7 @@ broken-packages:
   - LslPlus
   - lsp-test
   - lsystem
+  - ltext
   - ltk
   - lua-bc
   - luachunk
@@ -6826,17 +7071,20 @@ broken-packages:
   - machines-amazonka
   - machines-process
   - machines-zlib
+  - mackerel-client
   - maclight
   - macos-corelibs
   - macosx-make-standalone
   - madlang
   - mage
   - magic-wormhole
+  - magicbane
   - MagicHaskeller
   - magico
   - magma
   - mahoro
   - maid
+  - mail-pool
   - mailbox-count
   - mailchimp
   - mailchimp-subscribe
@@ -6872,6 +7120,7 @@ broken-packages:
   - map-exts
   - map-reduce-folds
   - map-syntax
+  - mapalgebra
   - Mapping
   - mappy
   - marionetta
@@ -6879,6 +7128,7 @@ broken-packages:
   - markdown-pap
   - markdown2svg
   - marked-pretty
+  - markov-chain-usage-model
   - markov-processes
   - markov-realization
   - markup
@@ -6890,12 +7140,16 @@ broken-packages:
   - marxup
   - masakazu-bot
   - MASMGen
+  - massiv
+  - massiv-io
   - massiv-test
   - master-plan
+  - matchable-th
   - matchers
   - math-grads
   - mathblog
   - mathflow
+  - mathgenealogy
   - mathlink
   - matplotlib
   - matrix-as-xyz
@@ -6913,6 +7167,7 @@ broken-packages:
   - MazesOfMonad
   - MBot
   - mbox-tools
+  - mbug
   - MC-Fold-DP
   - mcl
   - mcm
@@ -6930,19 +7185,20 @@ broken-packages:
   - mecab
   - mech
   - Mecha
-  - mechs
   - Mechs
+  - mechs
   - med-module
   - mediabus
   - mediabus-fdk-aac
   - mediabus-rtp
   - mediawiki
+  - mediawiki2latex
   - medium-sdk-haskell
+  - mega-sdist
   - mellon-core
   - mellon-gpio
   - mellon-web
   - melody
-  - membrain
   - memcache-conduit
   - memcache-haskell
   - memcached-binary
@@ -6983,8 +7239,10 @@ broken-packages:
   - microgroove
   - microlens-each
   - micrologger
+  - microsoft-translator
   - MicrosoftTranslator
   - mida
+  - midi-simple
   - midi-utils
   - midimory
   - midisurface
@@ -6995,6 +7253,7 @@ broken-packages:
   - mikrokosmos
   - miku
   - mime-directory
+  - min-max-pqueue
   - minecraft-data
   - minesweeper
   - miniforth
@@ -7011,6 +7270,7 @@ broken-packages:
   - mios
   - mirror-tweet
   - miso-action-logger
+  - miso-examples
   - miss
   - miss-porcelain
   - missing-py2
@@ -7022,9 +7282,6 @@ broken-packages:
   - ml-w
   - mlist
   - mltool
-  - mmark
-  - mmark-cli
-  - mmark-ext
   - mmtf
   - mmtl
   - mmtl-base
@@ -7039,15 +7296,14 @@ broken-packages:
   - module-management
   - modulespection
   - modulo
-  - moe
   - Moe
+  - moe
   - MoeDict
   - mohws
   - mole
   - mollie-api-haskell
   - monad-atom
   - monad-atom-simple
-  - monad-chronicle
   - monad-codec
   - monad-dijkstra
   - monad-exception
@@ -7123,7 +7379,6 @@ broken-packages:
   - morphisms-objects
   - morte
   - mosaico-lib
-  - moss
   - mount
   - movie-monad
   - mp
@@ -7141,6 +7396,8 @@ broken-packages:
   - mrifk
   - mrm
   - ms
+  - msgpack
+  - msgpack-aeson
   - msgpack-idl
   - msgpack-rpc
   - msh
@@ -7236,9 +7493,11 @@ broken-packages:
   - nanovg
   - nanovg-simple
   - nanq
+  - NaperianNetCDF
   - narc
   - nat-sized-numbers
   - nationstates
+  - nats-queue
   - natural
   - natural-number
   - naver-translate
@@ -7261,6 +7520,9 @@ broken-packages:
   - nested-sequence
   - NestedFunctor
   - nestedmap
+  - net-mqtt
+  - net-spider
+  - net-spider-cli
   - net-spider-pangraph
   - net-spider-rpl
   - netclock
@@ -7279,6 +7541,8 @@ broken-packages:
   - network-address
   - network-anonymous-i2p
   - network-anonymous-tor
+  - network-api-support
+  - network-arbitrary
   - network-builder
   - network-bytestring
   - network-connection
@@ -7294,17 +7558,14 @@ broken-packages:
   - network-run
   - network-server
   - network-service
-  - network-simple
   - network-simple-sockaddr
-  - network-simple-tls
-  - network-simple-ws
-  - network-simple-wss
   - network-stream
   - network-topic-models
   - network-transport-amqp
   - network-transport-inmemory
   - network-transport-tcp
   - network-transport-tests
+  - network-uri-json
   - network-voicetext
   - network-wai-router
   - network-websocket
@@ -7334,12 +7595,12 @@ broken-packages:
   - nitro
   - niv
   - nixfromnpm
-  - nixpkgs-update
   - nkjp
   - nlp-scores
   - nlp-scores-scripts
   - nm
   - NMap
+  - nn
   - nntp
   - no-role-annots
   - noether
@@ -7353,13 +7614,11 @@ broken-packages:
   - Nomyx-Web
   - non-empty-zipper
   - NonEmpty
-  - nonempty-containers
   - NonEmptyList
   - normalization-insensitive
   - NoSlow
   - not-gloss-examples
   - notcpp
-  - notifications-tray-icon
   - notmuch-haskell
   - notmuch-web
   - np-linear
@@ -7404,6 +7663,7 @@ broken-packages:
   - objectid
   - ObjectIO
   - objective
+  - oblivious-transfer
   - ocaml-export
   - octane
   - octohat
@@ -7424,8 +7684,8 @@ broken-packages:
   - olwrapper
   - omaketex
   - ombra
-  - omega
   - Omega
+  - omega
   - omnifmt
   - on-a-horse
   - onama
@@ -7440,6 +7700,7 @@ broken-packages:
   - open-haddock
   - open-pandoc
   - open-signals
+  - open-typerep
   - OpenAFP
   - OpenAFP-Utils
   - openapi-petstore
@@ -7453,6 +7714,7 @@ broken-packages:
   - OpenSCAD
   - opensoundcontrol-ht
   - openssh-github-keys
+  - openssh-protocol
   - opentheory-char
   - opentok
   - opentype
@@ -7461,6 +7723,8 @@ broken-packages:
   - openweathermap
   - Operads
   - operational-extra
+  - opml-conduit
+  - opn
   - optima
   - optimal-blocks
   - optimization
@@ -7468,7 +7732,6 @@ broken-packages:
   - optional
   - options-time
   - optparse-applicative-simple
-  - optparse-enum
   - orc
   - orchestrate
   - OrchestrateDB
@@ -7505,20 +7768,27 @@ broken-packages:
   - packed-dawg
   - packed-multikey-map
   - packedstring
+  - packer-messagepack
   - packman
   - packunused
   - pacman-memcache
   - padKONTROL
+  - pads-haskell
   - pagarme
   - PageIO
   - pagure-hook-receiver
   - Paillier
+  - pairing
   - pam
   - panda
+  - pandoc-emphasize-code
   - pandoc-include
+  - pandoc-include-code
   - pandoc-japanese-filters
   - pandoc-lens
+  - pandoc-markdown-ghci-filter
   - pandoc-plantuml-diagrams
+  - pandoc-pyplot
   - pandoc-unlit
   - PandocAgda
   - pang-a-lambda
@@ -7543,7 +7813,7 @@ broken-packages:
   - Parallel-Arrows-Eden
   - parallel-tasks
   - parameterized
-  - paramtree
+  - parameterized-utils
   - paranoia
   - parco
   - parco-attoparsec
@@ -7608,6 +7878,7 @@ broken-packages:
   - pedestrian-dag
   - peg
   - peggy
+  - pell
   - penny
   - penny-bin
   - penny-lib
@@ -7617,8 +7888,9 @@ broken-packages:
   - peregrin
   - perf
   - perf-analysis
-  - perfecthash
+  - perfect-vector-shuffle
   - PerfectHash
+  - perfecthash
   - perhaps
   - periodic
   - perm
@@ -7640,10 +7912,8 @@ broken-packages:
   - persistent-protobuf
   - persistent-ratelimit
   - persistent-refs
-  - persistent-relational-record
   - persistent-template-classy
   - persistent-test
-  - persistent-typed-db
   - persistent-vector
   - persistent-zookeeper
   - persona
@@ -7682,11 +7952,13 @@ broken-packages:
   - pier-core
   - piet
   - pig
+  - pinboard-notes-backup
   - pinchot
   - ping
   - pinpon
   - Pipe
   - pipe-enumerator
+  - piped
   - pipes-async
   - pipes-attoparsec-streaming
   - pipes-bgzf
@@ -7703,9 +7975,6 @@ broken-packages:
   - pipes-illumina
   - pipes-io
   - pipes-key-value-csv
-  - pipes-network
-  - pipes-network-tls
-  - pipes-network-ws
   - pipes-p2p
   - pipes-p2p-examples
   - pipes-protolude
@@ -7736,7 +8005,6 @@ broken-packages:
   - plat
   - platinum-parsing
   - PlayingCards
-  - plex
   - plist-buddy
   - plocketed
   - plot
@@ -7759,7 +8027,6 @@ broken-packages:
   - pocket-dns
   - point-octree
   - pointfree-fancy
-  - pointful
   - pointless-lenses
   - pointless-rewrite
   - pokemon-go-protobuf-types
@@ -7770,12 +8037,10 @@ broken-packages:
   - polh-lexicon
   - polimorf
   - Pollutocracy
-  - poly
   - poly-control
   - polydata
   - polydata-core
   - polynomial
-  - polysemy
   - polysemy-plugin
   - polysemy-RandomFu
   - polysemy-zoo
@@ -7783,6 +8048,7 @@ broken-packages:
   - polysoup
   - polytypeable
   - polytypeable-utils
+  - pomaps
   - pomodoro
   - pomohoro
   - ponder
@@ -7804,7 +8070,6 @@ broken-packages:
   - postgres-tmp
   - postgres-websockets
   - postgresql-copy-escape
-  - postgresql-lo-stream
   - postgresql-named
   - postgresql-query
   - postgresql-simple-bind
@@ -7818,6 +8083,7 @@ broken-packages:
   - postgrest
   - postgrest-ws
   - postie
+  - postmark
   - postmark-streams
   - potato-tool
   - potoki
@@ -7857,11 +8123,9 @@ broken-packages:
   - preview
   - prim-array
   - primes-type
-  - primitive-addr
   - primitive-atomic
   - primitive-checked
   - primitive-containers
-  - primitive-extras
   - primitive-indexed
   - primitive-simd
   - primitive-sort
@@ -7888,7 +8152,6 @@ broken-packages:
   - procrastinating-variable
   - procstat
   - producer
-  - product
   - prof2dot
   - prof2pretty
   - progress
@@ -7900,12 +8163,13 @@ broken-packages:
   - project-m36
   - projectile
   - prolog-graph
+  - prolog-graph-lib
+  - prometheus
   - prometheus-effect
   - promise
   - pronounce
   - proof-combinators
   - propane
-  - propellor
   - Proper
   - properties
   - property-list
@@ -7960,6 +8224,7 @@ broken-packages:
   - puzzle-draw
   - puzzle-draw-cmdline
   - pvd
+  - PyF
   - pyffi
   - pyfi
   - python-pickle
@@ -7996,7 +8261,7 @@ broken-packages:
   - quick-schema
   - QuickAnnotate
   - quickbooks
-  - quickcheck-arbitrary-template
+  - quickcheck-combinators
   - quickcheck-poly
   - quickcheck-property-comb
   - quickcheck-property-monad
@@ -8006,8 +8271,8 @@ broken-packages:
   - quickcheck-report
   - quickcheck-state-machine
   - quickcheck-state-machine-distributed
+  - quickcheck-string-random
   - quickcheck-webdriver
-  - quickcheck-with-counterexamples
   - QuickCheckVariant
   - QuickPlot
   - quickpull
@@ -8032,6 +8297,7 @@ broken-packages:
   - radium
   - radium-formula-parser
   - radix
+  - radixtree
   - rados-haskell
   - raft
   - rail-compiler-editor
@@ -8040,6 +8306,7 @@ broken-packages:
   - raketka
   - rakhana
   - rakuten
+  - ralist
   - rallod
   - raml
   - rand-vars
@@ -8049,12 +8316,10 @@ broken-packages:
   - random-derive
   - random-eff
   - random-effin
-  - random-fu-multivariate
   - random-hypergeometric
   - random-stream
   - RandomDotOrg
   - Range
-  - range-set-list
   - range-space
   - rangemin
   - rank1dynamic
@@ -8075,7 +8340,6 @@ broken-packages:
   - rasa-ext-vim
   - rascal
   - Rasenschach
-  - rating-chgk-info
   - rattle
   - rattletrap
   - raven-haskell-scotty
@@ -8105,7 +8369,6 @@ broken-packages:
   - reactor
   - read-io
   - readline-statevar
-  - readme-lhs
   - readpyc
   - readshp
   - really-simple-xml-parser
@@ -8127,13 +8390,14 @@ broken-packages:
   - reduce-equations
   - reedsolomon
   - reenact
-  - ref
   - Ref
+  - ref
   - ref-fd
   - ref-mtl
   - refcount
   - Referees
   - refh
+  - refined
   - reflection-extras
   - reflex
   - reflex-animation
@@ -8145,6 +8409,9 @@ broken-packages:
   - reflex-orphans
   - reflex-sdl2
   - reflex-transformers
+  - reflex-vty
+  - reform-happstack
+  - reform-hsp
   - reformat
   - refresht
   - refurb
@@ -8181,6 +8448,8 @@ broken-packages:
   - reified-records
   - reify
   - relacion
+  - relapse
+  - relation
   - relational-postgresql8
   - relative-date
   - reload
@@ -8216,10 +8485,14 @@ broken-packages:
   - reprinter
   - reproject
   - req-conduit
+  - req-oauth2
+  - req-url-extra
+  - reqcatcher
   - request-monad
   - require
   - reserve
   - reservoir
+  - resin
   - resistor-cube
   - resolve
   - resolve-trivial-conflicts
@@ -8259,7 +8532,7 @@ broken-packages:
   - rfc-psql
   - rfc-redis
   - rfc-servant
-  - rfc1413-server
+  - rg
   - rhythm-game-tutorial
   - RichConditional
   - ridley
@@ -8268,7 +8541,6 @@ broken-packages:
   - riff
   - ring-buffer
   - ring-buffers
-  - rio-prettyprint
   - riot
   - risc386
   - riscv-isa
@@ -8280,6 +8552,7 @@ broken-packages:
   - rl-satton
   - Rlang-QQ
   - rlglue
+  - RLP
   - rlwe-challenges
   - rmonad
   - RMP
@@ -8347,7 +8620,7 @@ broken-packages:
   - safe-json
   - safe-lazy-io
   - safe-length
-  - safe-money-xmlbf
+  - safe-money-store
   - safe-plugins
   - safe-printf
   - safecopy-store
@@ -8360,7 +8633,6 @@ broken-packages:
   - sai-shape-syb
   - sajson
   - salak-toml
-  - salak-yaml
   - Salsa
   - saltine-quickcheck
   - salvia
@@ -8388,14 +8660,15 @@ broken-packages:
   - savage
   - sax
   - SBench
+  - sbv
   - sbvPlugin
   - sc2-lowlevel
   - sc2-proto
   - sc3-rdu
   - scalable-server
   - scaleimage
-  - scalendar
   - SCalendar
+  - scalendar
   - scalp-webhooks
   - scan-metadata
   - scan-vector-machine
@@ -8409,7 +8682,6 @@ broken-packages:
   - scholdoc-citeproc
   - scholdoc-texmath
   - scholdoc-types
-  - SciBaseTypes
   - scidb-hquery
   - science-constants-dimensional
   - SciFlow
@@ -8444,6 +8716,7 @@ broken-packages:
   - sde-solver
   - sdl2-cairo-image
   - sdl2-compositor
+  - sdl2-fps
   - sdr
   - seakale
   - seakale-postgresql
@@ -8458,7 +8731,6 @@ broken-packages:
   - secret-sharing
   - secrm
   - sednaDBXML
-  - selda-json
   - selectors
   - SelectSequencesFromMSA
   - selenium
@@ -8467,8 +8739,7 @@ broken-packages:
   - Semantique
   - semdoc
   - semi-iso
-  - semialign
-  - semialign-indexed
+  - semibounded-lattices
   - Semigroup
   - semigroupoids-syntax
   - semigroups-actions
@@ -8498,12 +8769,14 @@ broken-packages:
   - servant-aeson-specs
   - servant-auth-cookie
   - servant-auth-hmac
+  - servant-auth-server
   - servant-auth-token
   - servant-auth-token-acid
   - servant-auth-token-api
   - servant-auth-token-leveldb
   - servant-auth-token-persistent
   - servant-auth-token-rocksdb
+  - servant-checked-exceptions
   - servant-cli
   - servant-client-namedargs
   - servant-csharp
@@ -8511,10 +8784,10 @@ broken-packages:
   - servant-db-postgresql
   - servant-dhall
   - servant-examples
+  - servant-exceptions
   - servant-generate
   - servant-generic
   - servant-github
-  - servant-github-webhook
   - servant-haxl-client
   - servant-hmac-auth
   - servant-http-streams
@@ -8524,12 +8797,15 @@ broken-packages:
   - servant-matrix-param
   - servant-namedargs
   - servant-nix
+  - servant-pandoc
   - servant-pool
   - servant-postgresql
   - servant-proto-lens
+  - servant-purescript
   - servant-pushbullet-client
   - servant-py
   - servant-quickcheck
+  - servant-rawm
   - servant-reason
   - servant-reflex
   - servant-router
@@ -8537,10 +8813,15 @@ broken-packages:
   - servant-server-namedargs
   - servant-smsc-ru
   - servant-snap
+  - servant-static-th
+  - servant-streaming
   - servant-streaming-client
   - servant-streaming-docs
   - servant-streaming-server
+  - servant-subscriber
+  - servant-swagger-tags
   - servant-waargonaut
+  - servant-websockets
   - servant-xml
   - servant-zeppelin
   - servant-zeppelin-client
@@ -8548,6 +8829,7 @@ broken-packages:
   - servant-zeppelin-swagger
   - server-generic
   - serverless-haskell
+  - serversession-backend-redis
   - serversession-frontend-snap
   - serversession-frontend-yesod
   - services
@@ -8557,7 +8839,6 @@ broken-packages:
   - sessions
   - sessiontypes
   - sessiontypes-distributed
-  - set-cover
   - set-with
   - setdown
   - setgame
@@ -8572,6 +8853,7 @@ broken-packages:
   - sfnt2woff
   - SFont
   - SG
+  - sgd
   - SGdemo
   - sgf
   - SGplus
@@ -8617,13 +8899,14 @@ broken-packages:
   - sibe
   - sifflet
   - sifflet-lib
+  - siggy-chardust
   - sigma-ij
+  - sign
   - signals
   - signed-multiset
   - silvi
   - simd
   - simgi
-  - simple
   - simple-actors
   - simple-affine-space
   - simple-atom
@@ -8644,13 +8927,10 @@ broken-packages:
   - simple-nix
   - simple-pascal
   - simple-pipe
-  - simple-postgresql-orm
   - simple-rope
-  - simple-session
+  - simple-src-utils
   - simple-tabular
   - simple-tar
-  - simple-templates
-  - simple-units
   - simple-vec3
   - simple-zipper
   - simpleargs
@@ -8688,6 +8968,7 @@ broken-packages:
   - skylark-client
   - skype4hs
   - slack
+  - slate
   - slave-thread
   - slidemews
   - Slides
@@ -8726,6 +9007,7 @@ broken-packages:
   - snake
   - snake-game
   - snap
+  - snap-accept
   - snap-auth-cli
   - snap-blaze-clay
   - snap-configuration-utilities
@@ -8849,11 +9131,15 @@ broken-packages:
   - splay
   - splaytree
   - splines
+  - split-morphism
   - splitter
   - splot
   - Spock
   - Spock-api-ghcjs
+  - Spock-api-server
   - Spock-auth
+  - Spock-core
+  - Spock-digestive
   - Spock-lucid
   - Spock-worker
   - spoonutil
@@ -8874,7 +9160,6 @@ broken-packages:
   - sqlvalue-list
   - sqsd-local
   - squeal-postgresql
-  - squeeze
   - srcinst
   - sscan
   - sscgi
@@ -8912,6 +9197,7 @@ broken-packages:
   - stackage-types
   - stackage-upload
   - stackage2nix
+  - stacked-dag
   - standalone-derive-topdown
   - starling
   - stash
@@ -8943,6 +9229,7 @@ broken-packages:
   - stemmer
   - stemmer-german
   - stepwise
+  - stern-brocot
   - stgi
   - stm-chunked-queues
   - stm-containers
@@ -8951,6 +9238,7 @@ broken-packages:
   - stm-io-hooks
   - stm-promise
   - stm-stats
+  - stm-supply
   - stmcontrol
   - stochastic
   - Stomp
@@ -8965,8 +9253,6 @@ broken-packages:
   - stratum-tool
   - stratux
   - stratux-demo
-  - stratux-http
-  - stratux-types
   - stratux-websockets
   - stream
   - stream-fusion
@@ -8977,12 +9263,10 @@ broken-packages:
   - streaming-cassava
   - streaming-conduit
   - streaming-fft
-  - streaming-lzma
   - streaming-png
   - streaming-postgresql-simple
   - streaming-process
   - streaming-sort
-  - streaming-utils
   - strelka
   - strict-data
   - StrictBench
@@ -8996,13 +9280,16 @@ broken-packages:
   - stripe-haskell
   - stripe-http-client
   - stripe-http-streams
+  - stripe-tests
   - structural-induction
   - structural-traversal
   - structured-mongoDB
   - structures
   - stt
   - stunts
+  - stylist
   - stylized
+  - suavemente
   - sub-state
   - subhask
   - subleq-toolchain
@@ -9023,6 +9310,7 @@ broken-packages:
   - sunroof-server
   - super-user-spark
   - superbubbles
+  - superbuffer
   - supercollider-ht
   - supercollider-midi
   - superconstraints
@@ -9030,6 +9318,7 @@ broken-packages:
   - supermonad
   - supero
   - supervisor
+  - supervisors
   - supplemented
   - surjective
   - sv
@@ -9037,8 +9326,8 @@ broken-packages:
   - SVD2HS
   - svfactor
   - svg-builder-fork
-  - svg2q
   - SVG2Q
+  - svg2q
   - svgutils
   - svm-simple
   - svndump
@@ -9055,16 +9344,14 @@ broken-packages:
   - sylvia
   - sym
   - sym-plot
-  - symantic
-  - symantic-cli
   - symantic-http-test
-  - symantic-lib
   - symantic-xml
   - symengine
   - symengine-hs
   - sync
   - sync-mht
   - syncthing-hs
+  - syntactic
   - syntax
   - syntax-attoparsec
   - syntax-example
@@ -9091,15 +9378,15 @@ broken-packages:
   - t3-server
   - ta
   - table
+  - table-layout
   - table-tennis
   - tableaux
-  - tables
   - Tables
+  - tables
   - tablestorage
   - Tablify
   - tabloid
   - tabs
-  - taffybar
   - tag-bits
   - tag-stream
   - tagged-exception-core
@@ -9111,7 +9398,6 @@ broken-packages:
   - tagsoup-megaparsec
   - tagsoup-parsec
   - tagsoup-selection
-  - tai
   - tai64
   - takahashi
   - Takusen
@@ -9129,16 +9415,18 @@ broken-packages:
   - task-distribution
   - taskell
   - tasty-auto
+  - tasty-discover
   - tasty-fail-fast
   - tasty-groundhog-converters
   - tasty-hedgehog-coverage
+  - tasty-hspec
   - tasty-integrate
   - tasty-jenkins-xml
   - tasty-laws
   - tasty-lens
   - tasty-stats
   - tasty-tap
-  - tasty-travis
+  - Taxonomy
   - TaxonomyTools
   - TBC
   - TBit
@@ -9176,7 +9464,6 @@ broken-packages:
   - tensorflow-opgen
   - tensorflow-ops
   - tensorflow-proto
-  - termbox-banana
   - termbox-bindings
   - terminal-punch
   - terminal-text
@@ -9213,7 +9500,6 @@ broken-packages:
   - text-containers
   - text-generic-pretty
   - text-icu-normalized
-  - text-icu-translit
   - text-lens
   - text-locale-encoding
   - text-markup
@@ -9221,11 +9507,12 @@ broken-packages:
   - text-plus
   - text-position
   - text-register-machine
-  - text-show-instances
+  - text-replace
   - text-time
   - text-utf8
   - text-xml-qq
   - text-zipper-monad
+  - text1
   - textmatetags
   - textocat-api
   - textual
@@ -9251,7 +9538,6 @@ broken-packages:
   - Theora
   - theoremquest
   - theoremquest-client
-  - these-lens
   - these-skinny
   - thih
   - thimk
@@ -9264,6 +9550,7 @@ broken-packages:
   - thrift
   - throttled-io-loop
   - through-text
+  - throwable-exceptions
   - thumbnail-plus
   - tic-tac-toe
   - tickle
@@ -9299,6 +9586,7 @@ broken-packages:
   - timers-tick
   - timeseries
   - timespan
+  - timeutils
   - timezone-unix
   - tintin
   - tiny-scheduler
@@ -9331,10 +9619,11 @@ broken-packages:
   - tomato-rubato-openal
   - toml
   - tomland
+  - tomlcheck
   - too-many-cells
   - toodles
-  - top
   - Top
+  - top
   - topkata
   - torch
   - TORCS
@@ -9346,7 +9635,6 @@ broken-packages:
   - toysolver
   - tpar
   - tpb
-  - tpdb
   - trace
   - trace-call
   - trace-function-call
@@ -9374,7 +9662,11 @@ broken-packages:
   - translatable-intset
   - translate
   - translate-cli
+  - trasa
+  - trasa-client
   - trasa-extra
+  - trasa-form
+  - trasa-server
   - trasa-th
   - travis
   - travis-meta-yaml
@@ -9404,6 +9696,7 @@ broken-packages:
   - TrieMap
   - tries
   - trigger
+  - trim
   - trimpolya
   - tripLL
   - trivia
@@ -9448,8 +9741,11 @@ broken-packages:
   - twill
   - twine
   - twitter
+  - twitter-conduit
   - twitter-enumerator
   - twitter-feed
+  - twitter-types
+  - twitter-types-lens
   - tx
   - txt
   - txtblk
@@ -9464,7 +9760,6 @@ broken-packages:
   - type-combinators-singletons
   - type-digits
   - type-eq
-  - type-errors
   - type-indexed-queues
   - type-int
   - type-interpreter
@@ -9496,6 +9791,7 @@ broken-packages:
   - types-compat
   - typesafe-precure
   - typescript-docs
+  - typograffiti
   - typography-geometry
   - tyro
   - u2f
@@ -9507,7 +9803,6 @@ broken-packages:
   - uhc-light
   - uhc-util
   - uhexdump
-  - uhttpc
   - ui-command
   - UMM
   - unagi-bloomfilter
@@ -9517,27 +9812,29 @@ broken-packages:
   - unbounded-delays-units
   - unboxed-containers
   - unbreak
+  - unfoldable
+  - unfoldable-restricted
   - uni-graphs
   - uni-uDrawGraph
   - unicode-normalization
   - unicode-show
   - unicode-symbols
   - uniform-io
+  - union
   - union-map
+  - Unique
   - uniqueid
   - uniquely-represented-sets
   - units-attoparsec
   - unittyped
   - unity-testresult-parser
   - unitym-yesod
-  - universe
-  - universe-dependent-sum
-  - universe-instances-extended
   - universe-th
   - universum
   - unix-fcntl
   - unix-handle
   - unix-process-conduit
+  - unjson
   - unm-hip
   - unordered-containers-rematch
   - unordered-graphs
@@ -9584,6 +9881,7 @@ broken-packages:
   - usb-id-database
   - usb-iteratee
   - usb-safe
+  - userid
   - users-mysql-haskell
   - users-persistent
   - utc
@@ -9593,6 +9891,7 @@ broken-packages:
   - util-exception
   - util-primitive
   - util-primitive-control
+  - util-universe
   - uu-cco
   - uu-cco-examples
   - uu-cco-hut-parsing
@@ -9606,6 +9905,7 @@ broken-packages:
   - uxadt
   - v4l2
   - v4l2-examples
+  - vabal
   - vacuum
   - vacuum-cairo
   - vacuum-graphviz
@@ -9613,7 +9913,6 @@ broken-packages:
   - vacuum-ubigraph
   - valid-names
   - validate-input
-  - validated-literals
   - validated-types
   - Validation
   - validations
@@ -9647,6 +9946,7 @@ broken-packages:
   - vector-instances-collections
   - vector-random
   - vector-read-instances
+  - vector-space-map
   - vector-space-opengl
   - vector-static
   - vectortiles
@@ -9671,7 +9971,11 @@ broken-packages:
   - Villefort
   - vimus
   - vintage-basic
+  - vinyl
+  - vinyl-generics
+  - vinyl-gl
   - vinyl-json
+  - vinyl-named-sugar
   - vinyl-operational
   - vinyl-plus
   - vinyl-utils
@@ -9732,6 +10036,7 @@ broken-packages:
   - wai-request-spec
   - wai-responsible
   - wai-router
+  - wai-routes
   - wai-routing
   - wai-secure-cookies
   - wai-session-alt
@@ -9761,12 +10066,15 @@ broken-packages:
   - web-css
   - web-encodings
   - web-fpco
+  - web-inv-route
   - web-mongrel2
   - web-output
   - web-page
   - web-push
+  - web-routes-happstack
   - web-routes-quasi
   - web-routes-regular
+  - web-routes-th
   - web-routes-transformers
   - web-routing
   - web3
@@ -9775,11 +10083,13 @@ broken-packages:
   - WebBits
   - WebBits-Html
   - WebBits-multiplate
+  - webby
   - webcloud
   - WebCont
   - webcrank
   - webcrank-dispatch
   - webcrank-wai
+  - webdriver-angular
   - webdriver-snoy
   - webdriver-w3c
   - WeberLogic
@@ -9790,8 +10100,8 @@ broken-packages:
   - webserver
   - webshow
   - websockets-rpc
+  - websockets-simple
   - webwire
-  - weekdaze
   - weighted
   - weighted-regexp
   - welshy
@@ -9806,6 +10116,7 @@ broken-packages:
   - whiskers
   - whitespace
   - why3
+  - wide-word
   - WikimediaParser
   - wikipedia4epub
   - wild-bind-indicator
@@ -9828,6 +10139,7 @@ broken-packages:
   - wobsurv
   - woffex
   - wolf
+  - word
   - word2vec-model
   - WordAlignment
   - wordify
@@ -9874,7 +10186,6 @@ broken-packages:
   - wxSimpleCanvas
   - wxturtle
   - wyvern
-  - X
   - x-dsp
   - X11-extras
   - X11-rm
@@ -9899,9 +10210,12 @@ broken-packages:
   - xkcd
   - xleb
   - xlsior
+  - xlsx
+  - xlsx-tabular
   - xlsx-templater
   - xml-catalog
   - xml-conduit-decode
+  - xml-conduit-stylist
   - xml-enumerator
   - xml-enumerator-combinators
   - xml-html-conduit-lens
@@ -9917,7 +10231,7 @@ broken-packages:
   - xml-tydom-core
   - xml2json
   - xml2x
-  - xmlbf-xmlhtml
+  - xmlbf-xeno
   - XmlHtmlWriter
   - xmltv
   - XMMS
@@ -9954,7 +10268,6 @@ broken-packages:
   - yajl
   - yajl-enumerator
   - yam-job
-  - yam-redis
   - yam-servant
   - yam-transaction-odbc
   - yam-web
@@ -9981,7 +10294,6 @@ broken-packages:
   - yate
   - yavie
   - yaya
-  - yaya-hedgehog
   - yaya-unsafe
   - ycextra
   - yeller
@@ -10015,6 +10327,7 @@ broken-packages:
   - yesod-dsl
   - yesod-examples
   - yesod-fast-devel
+  - yesod-fay
   - yesod-form-richtext
   - yesod-gitrev
   - yesod-goodies
@@ -10048,6 +10361,7 @@ broken-packages:
   - yesod-tls
   - yesod-vend
   - yesod-worker
+  - yet-another-logger
   - YFrob
   - yggdrasil
   - yhccore
@@ -10055,6 +10369,7 @@ broken-packages:
   - yi-contrib
   - yi-core
   - yi-dynamic-configuration
+  - yi-emacs-colours
   - yi-frontend-pango
   - yi-frontend-vty
   - yi-fuzzy-open
@@ -10062,6 +10377,7 @@ broken-packages:
   - yi-keymap-cua
   - yi-keymap-emacs
   - yi-keymap-vim
+  - yi-language
   - yi-misc-modes
   - yi-mode-haskell
   - yi-mode-javascript
@@ -10128,6 +10444,7 @@ broken-packages:
   - zoom-cache-pcm
   - zoom-cache-sndfile
   - zoom-refs
+  - Zora
   - zre
   - zsh-battery
   - zsyntax
