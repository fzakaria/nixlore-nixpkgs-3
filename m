From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm: allow user configuration
Date: Mon, 27 Jun 2016 19:48:44 +0000
Message-ID: <16560.c228854611@nixpkgs.nixlore.dev>
In-Reply-To: <16560@nixpkgs.nixlore.dev>
References: <16560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16560#issuecomment-228854611
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I was thinking of was to pass the config text as a string, not a string path. The user could do `readFile whatever` themselves, if they wanted to store it externally.

Even simpler would be to pass the config file as a store path, so that you just conditionally copy it to `config.h`. Then, the user could do `dtvm.override { configFile = ./my-config.h; }` or somesuch.

If you wanted to be fancy, you could dispatch on the type to allow passing either the config text or a store path containing a config.
