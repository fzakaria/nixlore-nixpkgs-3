From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators.nix: broaden toINI usage
Date: Sat, 08 Sep 2018 16:16:52 +0000
Message-ID: <46303.c419654801@nixpkgs.nixlore.dev>
In-Reply-To: <46303@nixpkgs.nixlore.dev>
References: <46303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46303#issuecomment-419654801
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need a different generator, then make a different generator. INI is a specific format, one with these brackets, see https://en.wikipedia.org/wiki/INI_file . This change would even break backwards compatibility:
```nix
generators.toINI { mkSectionName = name: "section.${name}"; } { foo.bar = 1; }
```

currently evaluates to `"[section.foo]\nbar=1\n"`, but with this change would evaluate to `"section.foo\nbar=1\n"`.
