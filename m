From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fleet: 4.96.1 -> 5.0.1
Date: Sun, 27 Dec 2026 10:01:33 +0000
Message-ID: <605289.r6520568237@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289#pullrequestreview-6520568237
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227100133.xDcnzBbVpj47VAH0S1eblDomCrJVshRWRLAaMqdS3A4@z>

Approved.

It looks like the frontend build wants to use Node 24


```
fleet-frontend> configurePhase completed in 54 seconds
fleet-frontend> Running phase: buildPhase
yarn run v1.22.22
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
error @fleetdm/fleet@0.99.99: The engine "node" is incompatible with this module. Expected version "^24.10.0". Got "26.15.1"
error Commands cannot run with an incompatible environment.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error: builder for '/nix/store/i2n3q6rj1d2ipcrk1wzzwgglz108f8f0-fleet-frontend-5.0.1.drv' failed with exit code 1;
       last 25 log lines:
       > node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/ansi-html-community/bin/ansi-html: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/create-jest/bin/create-jest.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/sha.js/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/jest-cli/bin/jest.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/jest-playwright-preset/node_modules/jest/bin/jest.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/jest-playwright-preset/node_modules/uuid/dist/esm/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/ts-loader/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > node_modules/damerau-levenshtein/scripts/update-changelog.sh: interpreter directive changed from "#! /usr/bin/env bash" to "/nix/store/mwcsb6byym2vjz1vy8996ii7pf7hnfds-bash-5.3p20/bin/bash"
       > node_modules/webpack/bin/webpack.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/x6wq49p279jv616jm5fr2agzxpj05nw6-nodejs-24.24.0/bin/node"
       > finished yarnConfigHook
       > configurePhase completed in 54 seconds
       > Running phase: buildPhase
yarn run v1.22.22
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
error @fleetdm/fleet@0.99.99: The engine "node" is incompatible with this module. Expected version "^24.10.0". Got "26.15.1"
error Commands cannot run with an incompatible environment.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run:
       	nix log /nix/store/i2n3q6rj1d2ipcrk1wzzwgglz108f8f0-fleet-frontend-5.0.1.drv
error: 1 dependencies of derivation '/nix/store/2k8bdrwm5pm4x6j3gig4jk7wzycv29si-fleet-5.0.1-go-modules.drv' failed to build
```

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
