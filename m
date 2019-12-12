From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Thu, 12 Dec 2019 10:33:50 +0000
Message-ID: <75539.c564948996@nixpkgs.nixlore.dev>
In-Reply-To: <75539@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539#issuecomment-564948996
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hesitant about this because it puts a highly specific policy of how command line arguments are encoded in the standard library. It's not at all clear how universally applicable this is. For example, `v = false` is encoded as an empty string, but maybe in some CLI tools you want it to be encoded as `--no-v`.

The name `renderOptions` is rather vague. At first I thought this had something to do with the NixOS module system. Maybe something like `encodeGNUCommandLine` is more descriptive.

Escaping shell arguments should be handled elsewhere since you could also pass arguments as an array. So escaping could be done separately (e.g. `concatMap escapeShellArg (renderOptions ...)`).
