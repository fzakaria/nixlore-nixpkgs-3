From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchipfs: draft
Date: Mon, 06 Nov 2017 14:27:56 +0000
Message-ID: <18296.c342164371@nixpkgs.nixlore.dev>
In-Reply-To: <18296@nixpkgs.nixlore.dev>
References: <18296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18296#issuecomment-342164371
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, the usage of ipget is a bit problematic. It doesn't support getting tars added with `tar cat`, therefore we would loose deduplicating content of tarballs and only dedupe on tarball granularity... Besides it would add ipget as a dependency. We could add as a fallback curling from a gateway.

My intention was, as stated in the first comment, not to alter `hello`, but on the other hand, it works.
