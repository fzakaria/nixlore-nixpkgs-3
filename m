From: "realhackcraft" <realhackcraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: but
Date: Tue, 29 Dec 2026 01:26:43 +0000
Message-ID: <608766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608766
X-GitHub-Login: realhackcraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229012643.zPsl3TBGxG9CpRQ48h6N3x7McLVRN9F9Rua0sAN_LMo@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Building it fails unit tests involving the UI:
```
       > failures:
       >     command::legacy::status::tui::tests::branch_tests::pick_and_switch_prioritizes_cursor_branch
       >     command::legacy::status::tui::tests::branch_tests::pick_and_switch_to_branches
       >     command::legacy::status::tui::tests::branch_tests::pick_and_switch_to_stacked_branches
       >     command::legacy::status::tui::tests::branch_tests::switch_branch
       >     command::legacy::status::tui::tests::branch_tests::switching_to_workspace
       >     command::legacy::status::tui::tests::stack_tests::applying_stacks
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
but-0.23.7>   25      -     <text x="546 554 562" y="60" style="fill:#FFFFFF;font-weight:bold;">26y</text>
but-0.23.7>        25 +     <text x="546 554 562" y="60" style="fill:#FFFFFF;font-weight:bold;">27y</text>


       > failures:
       >     command::legacy::status::tui::tests::branch_tests::pick_and_switch_prioritizes_cursor_branch
       >     command::legacy::status::tui::tests::branch_tests::pick_and_switch_to_branches
       >     command::legacy::status::tui::tests::branch_tests::pick_and_switch_to_stacked_branches
       >     command::legacy::status::tui::tests::branch_tests::switch_branch
       >     command::legacy::status::tui::tests::branch_tests::switching_to_workspace
       >     command::legacy::status::tui::tests::stack_tests::applying_stacks
```
### Additional context

These failures all have to do with the time (26y vs 27y).

I cannot check the hydra status, the website crashes when I tried to search.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7mif9hgdllxrigj31n33611p52vzl536-source`

### Notify maintainers

@Parry-97

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608766
