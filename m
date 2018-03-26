From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudfoundry-cli fails to install
Date: Mon, 26 Mar 2018 04:39:47 +0000
Message-ID: <37841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37841
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ nix-shell -p cloudfoundry-cli 
these derivations will be built:
  /nix/store/s715afq2h04n8xxf2hllxkbrf4h2p731-cloudfoundry-cli-6.32.0.drv
building path(s) ‘/nix/store/nqfpfzpnyxc6l78l2jhbfdpszrg6xwd5-cloudfoundry-cli-6.32.0’
unpacking sources
unpacking source archive /nix/store/w15zh2021ibgf7vzlhgpq6vj4bpggdzg-source
source root is source
patching sources
configuring
building
code.cloudfoundry.org/cli/command/translatableerror
code.cloudfoundry.org/cli/vendor/github.com/blang/semver
code.cloudfoundry.org/cli/vendor/github.com/cloudfoundry/bytefmt
code.cloudfoundry.org/cli/vendor/golang.org/x/sys/unix
code.cloudfoundry.org/cli/cf/resources
code.cloudfoundry.org/cli/vendor/github.com/mattn/go-colorable
code.cloudfoundry.org/cli/vendor/github.com/SermoDigital/jose
code.cloudfoundry.org/cli/util
code.cloudfoundry.org/cli/vendor/github.com/mattn/go-isatty
code.cloudfoundry.org/cli/vendor/github.com/lunixbochs/vtclean
code.cloudfoundry.org/cli/types
code.cloudfoundry.org/cli/vendor/github.com/SermoDigital/jose/crypto
code.cloudfoundry.org/cli/vendor/github.com/fatih/color
code.cloudfoundry.org/cli/vendor/github.com/mattn/go-runewidth
code.cloudfoundry.org/cli/vendor/github.com/vito/go-interact/interact/terminal
code.cloudfoundry.org/cli/vendor/golang.org/x/text/internal/tag
code.cloudfoundry.org/cli/vendor/github.com/SermoDigital/jose/jwt
code.cloudfoundry.org/cli/vendor/golang.org/x/text/language
code.cloudfoundry.org/cli/cf
code.cloudfoundry.org/cli/version
code.cloudfoundry.org/cli/util/generic
code.cloudfoundry.org/cli/cf/configuration
code.cloudfoundry.org/cli/vendor/golang.org/x/net/websocket
code.cloudfoundry.org/cli/vendor/code.cloudfoundry.org/gofileutils/fileutils
code.cloudfoundry.org/cli/vendor/github.com/gogo/protobuf/proto
code.cloudfoundry.org/cli/vendor/github.com/cloudfoundry/noaa/consumer/internal
code.cloudfoundry.org/cli/vendor/github.com/cloudfoundry/noaa/errors
code.cloudfoundry.org/cli/vendor/github.com/SermoDigital/jose/jws
code.cloudfoundry.org/cli/vendor/github.com/gorilla/websocket
code.cloudfoundry.org/cli/util/glob
code.cloudfoundry.org/cli/vendor/github.com/google/go-querystring/query
code.cloudfoundry.org/cli/util/words
code.cloudfoundry.org/cli/vendor/github.com/cloudfoundry-incubator/cli-plugin-repo/web
code.cloudfoundry.org/cli/util/words/generator
code.cloudfoundry.org/cli/cf/configuration/confighelpers
code.cloudfoundry.org/cli/plugin/models
code.cloudfoundry.org/cli/cf/flags
code.cloudfoundry.org/cli/vendor/gopkg.in/yaml.v2
code.cloudfoundry.org/cli/cf/flagcontext
code.cloudfoundry.org/cli/plugin
code.cloudfoundry.org/cli/util/json
code.cloudfoundry.org/cli/cf/ssh/sigwinch
code.cloudfoundry.org/cli/vendor/github.com/docker/docker/vendor/golang.org/x/sys/unix
code.cloudfoundry.org/cli/cf/ssh/options
code.cloudfoundry.org/cli/vendor/golang.org/x/crypto/ssh/terminal
code.cloudfoundry.org/cli/vendor/golang.org/x/crypto/curve25519
code.cloudfoundry.org/cli/cf/configuration/pluginconfig
code.cloudfoundry.org/cli/vendor/golang.org/x/crypto/ed25519/internal/edwards25519
code.cloudfoundry.org/cli/util/downloader
code.cloudfoundry.org/cli/util/configv3
code.cloudfoundry.org/cli/vendor/github.com/vito/go-interact/interact
code.cloudfoundry.org/cli/util/sorting
code.cloudfoundry.org/cli/vendor/github.com/sajari/fuzzy
code.cloudfoundry.org/cli/actor/sharedaction
code.cloudfoundry.org/cli/vendor/golang.org/x/crypto/ed25519
code.cloudfoundry.org/cli/vendor/github.com/jessevdk/go-flags
code.cloudfoundry.org/cli/vendor/golang.org/x/crypto/ssh
code.cloudfoundry.org/cli/api/plugin/pluginerror
code.cloudfoundry.org/cli/util/ui
code.cloudfoundry.org/cli/api/plugin
code.cloudfoundry.org/cli/util/spellcheck
code.cloudfoundry.org/cli/command/common/internal
code.cloudfoundry.org/cli/vendor/github.com/docker/docker/pkg/term
code.cloudfoundry.org/cli/vendor/github.com/docker/distribution/vendor/github.com/opencontainers/go-digest
code.cloudfoundry.org/cli/actor/pluginaction
code.cloudfoundry.org/cli/cf/ssh/terminal
code.cloudfoundry.org/cli/vendor/github.com/docker/distribution/digestset
code.cloudfoundry.org/cli/api/plugin/wrapper
code.cloudfoundry.org/cli/vendor/github.com/docker/distribution/reference
code.cloudfoundry.org/cli/cf/i18n
code.cloudfoundry.org/cli/vendor/gopkg.in/cheggaaa/pb.v1
code.cloudfoundry.org/cli/actor/actionerror
code.cloudfoundry.org/cli/cf/formatters
code.cloudfoundry.org/cli/cf/errors
code.cloudfoundry.org/cli/cf/models
code.cloudfoundry.org/cli/cf/trace
code.cloudfoundry.org/cli/api/cloudcontroller/ccerror
code.cloudfoundry.org/cli/api/cloudcontroller/ccv2/constant
code.cloudfoundry.org/cli/vendor/github.com/bmizerany/pat
code.cloudfoundry.org/cli/api/cloudcontroller/ccversion
code.cloudfoundry.org/cli/api/uaa/internal
code.cloudfoundry.org/cli/api/cloudcontroller
code.cloudfoundry.org/cli/vendor/github.com/tedsuo/rata
code.cloudfoundry.org/cli/cf/api/resources
code.cloudfoundry.org/cli/cf/configuration/coreconfig
code.cloudfoundry.org/cli/cf/appfiles
code.cloudfoundry.org/cli/cf/actors/pluginrepo
code.cloudfoundry.org/cli/api/cloudcontroller/ccv2/internal
code.cloudfoundry.org/cli/cf/terminal
code.cloudfoundry.org/cli/api/uaa
code.cloudfoundry.org/cli/vendor/code.cloudfoundry.org/ykk
code.cloudfoundry.org/cli/api/cloudcontroller/ccv2
code.cloudfoundry.org/cli/vendor/github.com/sabhiram/go-gitignore
code.cloudfoundry.org/cli/vendor/github.com/sirupsen/logrus
code.cloudfoundry.org/cli/cf/net
code.cloudfoundry.org/cli/cf/uihelpers
code.cloudfoundry.org/cli/cf/actors/userprint
code.cloudfoundry.org/cli/cf/actors/plugininstaller
code.cloudfoundry.org/cli/command
code.cloudfoundry.org/cli/cf/manifest
code.cloudfoundry.org/cli/command/flag
code.cloudfoundry.org/cli/util/manifest
code.cloudfoundry.org/cli/api/cloudcontroller/ccv3/internal
code.cloudfoundry.org/cli/api/cloudcontroller/ccv3/constant
code.cloudfoundry.org/cli/api/cloudcontroller/wrapper
code.cloudfoundry.org/cli/api/cloudcontroller/ccv3
code.cloudfoundry.org/cli/api/uaa/noaabridge
code.cloudfoundry.org/cli/api/uaa/wrapper
code.cloudfoundry.org/cli/vendor/code.cloudfoundry.org/cfnetworking-cli-api/cfnetworking/networkerror
code.cloudfoundry.org/cli/vendor/code.cloudfoundry.org/cfnetworking-cli-api/cfnetworking/cfnetv1/internal
code.cloudfoundry.org/cli/vendor/code.cloudfoundry.org/cfnetworking-cli-api/cfnetworking
code.cloudfoundry.org/cli/util/progressbar
code.cloudfoundry.org/cli/util/panichandler
code.cloudfoundry.org/cli/vendor/github.com/gogo/protobuf/protoc-gen-gogo/descriptor
code.cloudfoundry.org/cli/cf/api/appevents
code.cloudfoundry.org/cli/cf/api/appfiles
code.cloudfoundry.org/cli/cf/api/appinstances
code.cloudfoundry.org/cli/cf/api/applicationbits
code.cloudfoundry.org/cli/cf/api/applications
code.cloudfoundry.org/cli/cf/api/authentication
code.cloudfoundry.org/cli/cf/api/copyapplicationsource
code.cloudfoundry.org/cli/cf/api/environmentvariablegroups
code.cloudfoundry.org/cli/cf/api/featureflags
code.cloudfoundry.org/cli/cf/api/organizations
code.cloudfoundry.org/cli/cf/api/password
code.cloudfoundry.org/cli/cf/api/quotas
code.cloudfoundry.org/cli/cf/api/securitygroups
code.cloudfoundry.org/cli/cf/api/securitygroups/defaults
code.cloudfoundry.org/cli/cf/api/securitygroups/spaces
code.cloudfoundry.org/cli/cf/api/spacequotas
code.cloudfoundry.org/cli/cf/api/spaces
code.cloudfoundry.org/cli/cf/api/stacks
code.cloudfoundry.org/cli/cf/api/securitygroups/defaults/running
code.cloudfoundry.org/cli/cf/api/securitygroups/defaults/staging
code.cloudfoundry.org/cli/vendor/code.cloudfoundry.org/cfnetworking-cli-api/cfnetworking/cfnetv1
code.cloudfoundry.org/cli/vendor/code.cloudfoundry.org/cfnetworking-cli-api/cfnetworking/wrapper
code.cloudfoundry.org/cli/vendor/github.com/gogo/protobuf/gogoproto
code.cloudfoundry.org/cli/vendor/github.com/cloudfoundry/sonde-go/events
code.cloudfoundry.org/cli/cf/ssh
code.cloudfoundry.org/cli/vendor/github.com/cloudfoundry/noaa
code.cloudfoundry.org/cli/actor/v3action
code.cloudfoundry.org/cli/vendor/github.com/cloudfoundry/noaa/consumer
code.cloudfoundry.org/cli/actor/v2action
code.cloudfoundry.org/cli/cf/api/logs
code.cloudfoundry.org/cli/cf/api
code.cloudfoundry.org/cli/actor/cfnetworkingaction
code.cloudfoundry.org/cli/actor/pushaction
code.cloudfoundry.org/cli/command/v2/shared
code.cloudfoundry.org/cli/command/v3/shared
code.cloudfoundry.org/cli/command/v3
code.cloudfoundry.org/cli/cf/requirements
code.cloudfoundry.org/cli/cf/actors/planbuilder
code.cloudfoundry.org/cli/cf/actors/servicebuilder
code.cloudfoundry.org/cli/cf/actors/brokerbuilder
code.cloudfoundry.org/cli/cf/actors
code.cloudfoundry.org/cli/cf/commandregistry
code.cloudfoundry.org/cli/cf/commands/service
code.cloudfoundry.org/cli/cf/commands/buildpack
code.cloudfoundry.org/cli/cf/help
code.cloudfoundry.org/cli/cf/commands/domain
code.cloudfoundry.org/cli/cf/commands/environmentvariablegroup
code.cloudfoundry.org/cli/cf/commands/user
code.cloudfoundry.org/cli/cf/commands/featureflag
code.cloudfoundry.org/cli/plugin/rpc
code.cloudfoundry.org/cli/cf/commands/pluginrepo
code.cloudfoundry.org/cli/cf/commands/quota
code.cloudfoundry.org/cli/cf/commands/route
code.cloudfoundry.org/cli/cf/commands/routergroups
code.cloudfoundry.org/cli/cf/commands/plugin
code.cloudfoundry.org/cli/cf/commands/securitygroup
code.cloudfoundry.org/cli/cf/commands/serviceaccess
code.cloudfoundry.org/cli/cf/commands/organization
code.cloudfoundry.org/cli/cf/commands/serviceauthtoken
code.cloudfoundry.org/cli/cf/commands/servicebroker
code.cloudfoundry.org/cli/cf/commands/servicekey
code.cloudfoundry.org/cli/cf/commands/space
code.cloudfoundry.org/cli/cf/commands/spacequota
code.cloudfoundry.org/cli/cf/commands
code.cloudfoundry.org/cli/command/plugin/shared
code.cloudfoundry.org/cli/cf/commands/application
code.cloudfoundry.org/cli/cf/commandsloader
code.cloudfoundry.org/cli/cf/cmd
code.cloudfoundry.org/cli/command/v2
code.cloudfoundry.org/cli/command/plugin
code.cloudfoundry.org/cli/command/common
code.cloudfoundry.org/cli
installing
post-installation fixup
sed: couldn't open temporary file /bin/sedMLc76Z: Operation not permitted
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nqfpfzpnyxc6l78l2jhbfdpszrg6xwd5-cloudfoundry-cli-6.32.0/bin
patching script interpreter paths in /nix/store/nqfpfzpnyxc6l78l2jhbfdpszrg6xwd5-cloudfoundry-cli-6.32.0
output ‘/nix/store/nqfpfzpnyxc6l78l2jhbfdpszrg6xwd5-cloudfoundry-cli-6.32.0’ is not allowed to refer to path ‘/nix/store/vwkwpgc9mkv7rrw6595x1qyh27zz9ym1-go-1.9.4’
error: build of ‘/nix/store/s715afq2h04n8xxf2hllxkbrf4h2p731-cloudfoundry-cli-6.32.0.drv’ failed
/Users/tomc/.nix-profile/bin/nix-shell: failed to build all dependencies
```

### Steps to reproduce

```
$ nix-shell -p cloudfoundry-cli
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 15.6.0, macOS 10.11.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(tomc): `"nixpkgs-18.09pre133750.18d3088ba8c"`
 - nixpkgs: `/Users/tomc/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37841
