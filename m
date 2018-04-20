From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Fri, 20 Apr 2018 18:25:54 +0000
Message-ID: <38485.c383182526@nixpkgs.nixlore.dev>
In-Reply-To: <38485@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#issuecomment-383182526
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great, thanks!

Few quick questions/comments now that I've started using it:

* Setting `localSystem.config = "x86_64-unknown-linux-musl"` is not enough, it appears if you want to set `config` you need to set it in addition to specifying `system`.  Since `system` can be 100% derived from `config` this was unexpected, although not a big deal.  This becomes slightly more of a problem/mismatch when I realized this also meant that things like `localSystem = lib.systems.examples.riscv64` (or any of the examples I think) doesn't work-- that is, elsewhere the unspecified attributes are "inferred" but not here.  Is this a known difference, and regardless would it be much work to resolve it?

* `system` is passed around various places--and a surprising number of places (particularly in NixOS tests) have code like:
`import <nixpkgs> { inherit system; }`.  or otherwise do things that doesn't consider or allow specifying localSystem.  For example `build-vms.nix`, as seen [in this (kludge) commit where I bake in the `localSystem.config` to use](https://github.com/nixos/nixpkgs/commit/eed8b55a953a0e8e885bf936fce953a810857e69)
As-is the `localSystem` specified is ignored which is unfortunate since you need to have/build not just the packages for your NixOS system but for ones you don't use in order to test.  If localSystem contains important values for correct execution this might break things in surprising ways.  Also, it'd probably be good to minimize the number of times the root of a nixpkgs tree is imported?

I'm not sure what the best solution for this is, I'm not sure how reasonable it  would be to try to plumb localSystem everywhere or what other options there might be.  But just thought I'd share/report to get some discussion going :).

Thanks!

-----

On a slightly related note: it'd be "nice" if there was a good way to invoke NixOS tests and other infrastructure with control over `localSystem` (or `crossSystem`!).  Unfortunately this is probably a large task, especially for things like `release.nix` which wants to map over `system`--it'd need to be reworked and it might not work out to be a very smooth transition.  Anyway just a thought :).

(it'd be great if Borg could --at least when asked-- do some musl testing, for example.  Anyway...)
