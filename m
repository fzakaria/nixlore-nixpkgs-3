From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm: rename unofficial package into proglodyte-wasm
Date: Thu, 16 Aug 2018 00:22:00 +0000
Message-ID: <44962.c413381160@nixpkgs.nixlore.dev>
In-Reply-To: <44962@nixpkgs.nixlore.dev>
References: <44962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44962#issuecomment-413381160
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, so alias for 18.09, and after branch-off remove the alias? (the idea, at least for me, is to avoid tricking people into thinking that's a kind of “official” wasm interpreter, as that was what I thought until I came upon `ocamlPackages.wasm` -- next step would have been to setup an alias from `wasm` to `ocamlPackages.wasm`, which is the official one)

Anyway, the following plan would likely make for less disruption than my initial idea of just removing the `wasm` package straightaway, at the cost of one more release before the `wasm` package finds its correct target:
 * Alias `wasm` to `proglodyte-wasm`
 * After 18.09 branch-off, remove the `wasm` alias
 * After 19.03 branch-off, add a `wasm` alias to `ocamlPackages.wasm`

Does that sound good to you?
