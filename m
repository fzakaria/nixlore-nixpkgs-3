From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime.denshi: init at 3.10.5
Date: Mon, 02 Mar 2026 09:57:42 +0000
Message-ID: <494341.r3875135748@nixpkgs.nixlore.dev>
In-Reply-To: <494341@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341#pullrequestreview-3875135748
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260302095742.9Mo6Z6IK3JL8njMinjvRoj1QxNUtDs_iS-d3-nXS-40@z>

Approved.

LGTM. The application builds and starts successfully on aarch64-darwin, and the logs confirm that the signing process was skipped.
```log
cat /Users/yzx9/.cache/nixpkgs-review/pr-494341-4/logs/seanime.passthru.denshi-aarch64-darwin.log | grep sign
node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
  • skipped macOS code signing  reason=identity explicitly is set to null
```
screenshot:

https://github.com/user-attachments/assets/51f0d4f8-208e-42b3-b0d3-b7149826ad38

Reviewed-by: yzx9 <yzx9@users.noreply.github.com>
