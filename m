From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm: allow user configuration
Date: Mon, 27 Jun 2016 19:24:27 +0000
Message-ID: <16560.c228848484@nixpkgs.nixlore.dev>
In-Reply-To: <16560@nixpkgs.nixlore.dev>
References: <16560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16560#issuecomment-228848484
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this doesn't make too much sense to me as is. What is the benefit of treating the config as a nix function? It's just a C header file, right? To me, it seems cleaner to simply pass it in as a string and leave it up to the user to decide how that string is produced.

`readFile` is a builtin, so should be available via `builtins.readFile`.
