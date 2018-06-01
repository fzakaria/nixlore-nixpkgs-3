From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: traefik: ship webui
Date: Fri, 01 Jun 2018 23:24:10 +0000
Message-ID: <41378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41378
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Copied over from #41208:

> Since 1.6.0, Træfik normally ships a webui (containous/traefik#2226) at http://localhost:8080/dashboard/, displaying current configuration, status and latest errors (if enabled).
> 
> The upstream build process seems to include spinning up a docker container, basically compiling files in webui using ng build --prod --no-delete-output-path --output-path ../static/ (from inside webui folder), which is then baked into the binary using go-bindata.
> 
> Our build process leaves the static folder empty, so the dashboard would return a 404.
> We should at least document that, but it would be even better if we shipped the dashboard too, as it's really nice :-)
> 
> I tried packaging ng and the webui subproject using yarn2nix, while trying to bump this package at an earlier attempt, but wasn't that successful.
> I got all dependencies properly nixified, but had problems with building the ng binary itself.

/cc @vdemeester @ryantm @xeji

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41378
