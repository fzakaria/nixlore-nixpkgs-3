From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Deno: init at 1.0.0
Date: Tue, 12 May 2020 08:52:35 +0000
Message-ID: <87653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding `deno` for it's `1.0.0` release

Resolves: #78461
Tracking issue for `1.0.0` release: https://github.com/denoland/deno/issues/2473
PR for `1.0.0` release: https://github.com/denoland/deno/pull/5273
Release post: <https://deno.land/v1>

~**Version is currently `1.0.0-rc3` as that's the latest release**. I will force-push once 1.0.0 is out (ETA 13th May)~

Any and all suggestions and criticisms welcome, most of my nix packaging experience is on my own machine so I'd like to know if I'm straying from best/good practices.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS (x86_64)
   - [x] macOS
   - [X] NixOS or other (aarch64 ARM)
    - Build passed, Build + Check ended SIGKILL 9 (Raspbian RPI4)
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

**Concerns**

* ~Currently using built zip~ Now building from source, not rebuilding v8 though
  * ~Probably preferable to build from source releases but had issues with `rusty_v8`~ Solved
  * Building from source + also building v8 from source is probably not preferred as v8 takes ages to build (maybe have it as optional?)
* ~The release has a `.d.ts` definition~
  * ~I haven't done much actual work with `deno` yet so IDK if I should install this somewhere~
  * ~The [deno_install](https://github.com/denoland/deno_install) script doesn't seem to touch it so it should be fine~
  * Can just grab this from running `deno tags > lib.deno.d.ts`
* It has it's own upgrade command
  * Just hope people dont touch it?/Let it not work?
  * Add a patch to remove or hide it?
* No versioning like existing node (and other language/interpreter) releases
  * Not of particular concern now but something to think about for future versions

---

**Tests of `deno` after install:**
```sh
deno --version
deno 1.0.0
v8 8.4.300
typescript 3.9.2
```
**Examples from help**
```
deno run https://deno.land/std/examples/welcome.ts
Welcome to Deno

deno eval "console.log(30933 + 404)"
31337
```
**Watch fs**

`watch.ts`:
```ts
const watcher = Deno.watchFs("./");
for await (const event of watcher) {
  console.log(">>>> event", event);
  // { kind: "create", paths: [ "/foo.txt" ] }
}
```
`deno run --allow-read watch.ts`

**Deno Packages/Programs**

`deno install --unstable --allow-read --allow-run -f https://deno.land/x/denon/denon.ts`

`~/.deno/bin/denon log.ts`

`log.ts`:
```ts
console.log("hello, world!")
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87653
base-commit: ade0eba99ddb4f559ce3daea2d073c92eeada5eb
