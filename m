From: "haslinger" <haslinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/manticore: SystemCallFilter lacks mincore
Date: Thu, 31 Dec 2026 17:50:29 +0000
Message-ID: <609912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609912
X-GitHub-Login: haslinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231175029.QiLdBqHGT9nnDoLTvjKVZmQk6URbmXNBmEX2cKBe5VU@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

You don't want pure AI generated output, so here you have an additional sentence from me as a starter, which only takes extra time to read. ;-) I wouldn't have been able to find the reason for the error, that occured, when I called manticore from a phoenix app, alone:
` 18:30:49.290 [error] Manticore bulk insert request failed for Elixir.PanWeb.Episode: %HTTPoison.Error{reason: :econnrefused, id: nil}`
Now comes the actual bug, that Claude Code helped me to uncover:

SystemCallFilter lacks mincore. Manticore 15.1.0 calls it as soon as a table has a part on disk, and the kernel ends it with SIGSYS. After that, it crashes at every start too.

greetings from Vienna!

### Steps to reproduce

send these to an empty Manticore; the last one crashes it. I tested this with the same filter in a temporary instance and it was reproducible. 

CREATE TABLE t (title text);
INSERT INTO t (id, title) VALUES (1, 'hello world');
FLUSH RAMCHUNK t;
SHOW TABLE t STATUS;
Log output: sig=31 … syscall=27, and in coredumpctl info: #0 mincore, #1 CSphIndex_VLN::GetStatus
Fix: add "mincore" to the list, as [#468763](https://github.com/NixOS/nixpkgs/pull/468763) did for VictoriaMetrics.

### Expected behaviour

no crash ;-)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 26.11 (Zokor), 26.11.3996.02a9f7a576ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"home-manager-26.11.tar.gz, nixos-26.11"`
 - nixpkgs: `/nix/store/f278imdr0bg9hm2v24yzpimi8frrkq0z-nixos-26.11/nixos`


### Notify maintainers

@onny

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609912
