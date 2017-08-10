From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.pullImage does not handle proxies correctly
Date: Thu, 10 Aug 2017 21:19:48 +0000
Message-ID: <28118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28118
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In order to run the docker daemon in most corporate environments, an HTTP proxy needs to be setup along the lines of https://stackoverflow.com/questions/23111631/cannot-download-docker-images-behind-a-proxy .

However, the current implementation of the dockerTools pullImage does not do anything like this, and is therefore failing from within my corporate network.

### Steps to reproduce

Attempt to pull any docker image from the docker hub with dockerTools.pullImage when a proxy is needed.

ERRO[0017] Handler for POST /v1.30/images/create returned error: Get https://registry-1.docker.io/v2/: net/http: request canceled while waiting for connection (Client.Timeout exceeded while awaiting headers)

## Technical details

* System: 17.03.1665.055e5c3578 (Gorilla)
* Nix version: 1.11.13
* Nixpkgs version: 17.09pre-git
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28118
