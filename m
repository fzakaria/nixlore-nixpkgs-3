From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 4.0.3 -> 4.1.0
Date: Thu, 19 Dec 2019 18:44:06 +0000
Message-ID: <75913.c567612642@nixpkgs.nixlore.dev>
In-Reply-To: <75913@nixpkgs.nixlore.dev>
References: <75913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75913#issuecomment-567612642
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... what to do about CI error?

> access to URI 'https://raw.githubusercontent.com/spdx/license-list-data/v3.6/json/licenses.json' is forbidden in restricted mode

I'm using `builtins.fetchurl` to retrieve the `licenses.json`.  Possible alternatives:

1.  Download a copy of `licenses.json` into platformio package folder.  I'm not a fan of bloating the repo with data files.
2.  Disable tests.  I'd rather not disable tests if that can be avoided.
3.  Build an incomplete `licenses.json` from `lib/licenses.nix`.  Not sure if this would contain sufficient info for the schema tests.
4.  Or maybe the CI just needs a trusted user to initiate the test?
