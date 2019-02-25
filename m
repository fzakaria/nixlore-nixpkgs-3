From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Mon, 25 Feb 2019 14:14:36 +0000
Message-ID: <56338.c467026200@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-467026200
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we drop 2 out of 4 plugin implementations, we can half the test matrix. For transition period `pathogen` and the `plug` configuration can be mapped onto the `native` backend + generating some deprecation warnings for a NixOS release. This way migrating should be relative straight forward and future changes to `vim-utils` easier to test.
