From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] palemoon: init at 27.0.3
Date: Tue, 10 Jan 2017 22:04:43 +0000
Message-ID: <21726.c271712676@nixpkgs.nixlore.dev>
In-Reply-To: <21726@nixpkgs.nixlore.dev>
References: <21726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21726#issuecomment-271712676
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a workaround: I renamed the source directory using the name attribute of fetch*.
The build succeeds now but the install process fails (I didn't try that before):
```
Error: /tmp/nix-build-palemoon-27.0.3.drv-0/palemoon-src/obj-x86_64-unknown-linux-gnu/browser/installer/package-manifest:197: Missing file(s): bin/browser/components/status4evar.xpt
Error: /tmp/nix-build-palemoon-27.0.3.drv-0/palemoon-src/obj-x86_64-unknown-linux-gnu/browser/installer/package-manifest:349: Missing file(s): bin/browser/components/status4evar.js
Error: /tmp/nix-build-palemoon-27.0.3.drv-0/palemoon-src/obj-x86_64-unknown-linux-gnu/browser/installer/package-manifest:350: Missing file(s): bin/browser/components/status4evar.manifes
```
