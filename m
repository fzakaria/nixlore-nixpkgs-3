From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Wed, 09 May 2018 21:45:34 +0000
Message-ID: <40186.c387885254@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-387885254
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar see https://github.com/NixOS/nixpkgs/commit/469fd8983276d851c19827cd9e78a89dd53a5914 and the new conditions based on `crossConfig`. It was just a convenient way to detect cross compilation from bash. Longer term I want to rename those to use some new var like `strictDeps` and define `strictDeps = buildPlatform != hostPlatform;` in nixpkgs. So tl;dr don't worry about `crossConfig` *other* than the usages in that commit.
