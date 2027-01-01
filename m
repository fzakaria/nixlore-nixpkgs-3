From: "esp0xdeadbeef" <esp0xdeadbeef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Fri, 01 Jan 2027 01:25:06 +0000
Message-ID: <69414.c8270050761@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-8270050761
X-GitHub-Login: esp0xdeadbeef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @graysontinker @NixOS/systemd @Mic92 @lheckemann @SuperSandro2000 @arianvp @Lassulus

I'm bumping this issue because the state it describes has not changed since
2020, and it is now actively misleading: the legacy `containers.*` module and
`nixos-container` CLI still ship in NixOS 26.11, while the plan in this issue
and the accepted [RFC 0108](https://github.com/NixOS/rfcs/blob/master/rfcs/0108-nixos-containers.md)
were never implemented.

### Where we are

- In 2020 the plan stated in this thread was explicit: *"We'd like to get rid
  of the `containers.*` module and the `nixos-container` package in the long
  run"*, replace the `ExecStartPost` networking workaround with
  `systemd-nspawn@`/`.nspawn` + networkd/machinectl, and deprecate the old
  implementation. This became
  [RFC 0108](https://github.com/NixOS/rfcs/blob/master/rfcs/0108-nixos-containers.md)
  (accepted 2022-01-12).
- The POC from RFC 0108,
  [#140669](https://github.com/NixOS/nixpkgs/pull/140669), was closed without
  being merged. Nearly five years after RFC 0108 was accepted, the old module
  and Perl CLI remain.
- The known bugs are still open or were closed without a fix:
  - [#43652](https://github.com/NixOS/nixpkgs/issues/43652) — `Failed to
    register machine: Machine 'X' already exists` on restart (opened 2018,
    closed 2021, but reproduced by users as late as 2026; tied to
    `--keep-unit` and orphaned `nsenter` scopes from
    `nixos-container root-login`/`run`).
  - [#486775](https://github.com/NixOS/nixpkgs/issues/486775) —
    `nixos-containers fail to restart after apply`; recovery requires
    `rm /run/systemd/machines/<id>` + restart `systemd-machined`.
  - [#389104](https://github.com/NixOS/nixpkgs/issues/389104) — container start
    hangs on services needing networking, because host veth/routes are only
    configured in `postStart`.
  - [#198639](https://github.com/NixOS/nixpkgs/issues/198639) —
    `systemd-networkd` extraVeth race.
  - [#26342](https://github.com/NixOS/nixpkgs/issues/26342) /
    [#42828](https://github.com/NixOS/nixpkgs/issues/42828) — `nixos-rebuild
    switch` kills container networking / detaches containers from their bridge.
  - [#75951](https://github.com/NixOS/nixpkgs/issues/75951) — dependency loop
    because the host-side veth only comes up after container start.
  - [#54389](https://github.com/NixOS/nixpkgs/issues/54389) — non-deterministic
    port-forwarding races.
  - [#471011](https://github.com/NixOS/nixpkgs/issues/471011) — interface names
    not escaped in device-unit dependencies, causing container start timeouts.
- The two candidate nixpkgs fixes are still not merged:
  - [#499574](https://github.com/NixOS/nixpkgs/pull/499574) (`nixos-container:
    use machinectl shell and systemd-run`) has had **0 reviews**, no assignee,
    is marked `9.needs: reviewer` + `2.status: stale`, and still has an
    unresolved shell-semantics discussion (`machinectl shell` login environment
    vs `systemd-run --machine --uid`; plus
    [#501050](https://github.com/NixOS/nixpkgs/issues/501050) `pam_lastlog2`
    breaking `machinectl shell` inside nspawn).
  - [#80169](https://github.com/NixOS/nixpkgs/pull/80169) (`nixos-containers:
    fix atomic restart`, opened 2020-02) is still open.
- Related upstream: systemd
  [**systemd/systemd#45102**](https://github.com/systemd/systemd/pull/45102)
  (machined registration timing) merged 2026-12-21, after systemd
  v263/v262.3, and is not in the pinned systemd 262.2; it does not address
  the `nsenter` scope or host-bridge ordering.
- The module has a `meta.maintainers` entry (`graysontinker`), but no active
  owner driving this issue/RFC/reviews; lifecycle bugs and PRs sit with the
  stale bot.

### The decision this issue needs (binary, no more band-aids)

**Either someone takes ownership of the RFC 0108 replacement (proper
`systemd-nspawn@`/`.nspawn` + networkd units, tests, migration path), or we
deprecate and remove the legacy `nixos-containers` module and
`nixos-container` CLI.**

Band-aids ([#499574](https://github.com/NixOS/nixpkgs/pull/499574) wrapper,
[#80169](https://github.com/NixOS/nixpkgs/pull/80169) `--keep-unit`) can land
as time-boxed intermediate steps **only with an owner and a regression test**
(root-login/run open → restart → rebuild; bridge/switch;
network-before-postStart). Merging one of them and returning to "fixed" is
exactly the situation we have had since 2020.

Removal mechanics are established in nixpkgs (recent examples in 26.11:
[`nixos/scx: remove module` #582812](https://github.com/NixOS/nixpkgs/pull/582812)
and [`nixos/minio: drop module` commit 48558f3007ca](https://github.com/NixOS/nixpkgs/commit/48558f3007cadb1dc3beee1813212b775a8a42a1)):
remove the module from `module-list.nix`, register removed options via
`nixos/modules/rename.nix` (`mkRemovedOptionModule`), add a release-note
entry, and migrate/remove in-tree users/tests, keeping channels green as
[RFC 0088](https://github.com/NixOS/rfcs/blob/master/rfcs/0088-nixpkgs-breaking-change-policy.md)
requires. Earlier "repair or drop" cases —
[gitit #167034](https://github.com/NixOS/nixpkgs/issues/167034) →
[removal #224460](https://github.com/NixOS/nixpkgs/pull/224460),
[winstone #56294](https://github.com/NixOS/nixpkgs/issues/56294),
[statsd #46118](https://github.com/NixOS/nixpkgs/issues/46118),
[cgmanager #30023](https://github.com/NixOS/nixpkgs/issues/30023) — show
removal is accepted when nobody steps up; the closest policy is
[RFC 0180](https://github.com/NixOS/rfcs/blob/master/rfcs/0180-broken-package-removal.md),
which covers unmaintained packages and modules depending on them.
For a module this widely used (94 test files reference `containers.` — 21 of
them dedicated `containers-*` tests — and `nixos/modules/profiles/nix-builder.nix`
currently lists it in `disabledModules`) the first release should carry
deprecation warnings + a migration guide, then removal in the next release,
keeping `/var/lib/nixos-containers` state untouched.

Can a maintainer state which of the two paths they want? If it is "fix it":
please assign an owner and reviewer for
[#499574](https://github.com/NixOS/nixpkgs/pull/499574) /
[#80169](https://github.com/NixOS/nixpkgs/pull/80169) and the RFC 0108 work.
If it is "remove it": deprecate/remove the module and CLI (my preferred change),
following [RFC 0108](https://github.com/NixOS/rfcs/blob/master/rfcs/0108-nixos-containers.md).
