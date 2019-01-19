From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Sat, 19 Jan 2019 13:32:57 +0000
Message-ID: <38698.c455780694@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-455780694
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started split. My plan:
- [x] `postgresqlPackages`, and make them extensible! https://github.com/NixOS/nixpkgs/pull/54319
- [x] fix stuff, so all should work with pg11
- [ ] change default to pg11. This is minimal plan for 19.03. Eveything else can go step by step
- [ ] enable JIT in pg11
- [ ] make aliases low-prio, so they don't appear in nix search. Instead, force postgresqlPackages to be present there
- [ ] rething NixOS module options (in regard to plugins)
- [ ] everything else
