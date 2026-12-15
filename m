From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update action to create package bumps
Date: Tue, 15 Dec 2026 17:22:16 +0000
Message-ID: <535351.c7743590507@nixpkgs.nixlore.dev>
In-Reply-To: <535351@nixpkgs.nixlore.dev>
References: <535351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535351#issuecomment-7743590507
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Existing version bump](https://github.com/NixOS/nixpkgs/issues/566503#issuecomment-5816063140) · [nixpkgs-update duplicate check](https://github.com/NixOS/nixpkgs-update/blob/375d2bae08773b3b8f816d3781a5bea478632b0f/src/Update.hs#L196-L200) · [merge bot constraints](https://github.com/NixOS/nixpkgs/blob/7cd98d60280a662ac98d0130c99fce38d04b3ecc/ci/github-script/merge.ts#L86-L156)

Maybe that's a policy that should be changed? I.e. stop depending on PR author for merging a version bump.

```text
on maintainer_request(existing_pr):
    require eligible_maintainer(base, all_touched_packages)
    require single_by_name_package(existing_pr)
    expected = trusted_updater(base, package)  # no code from the PR
    require expected.has_update
    require tree(base + expected.diff) == tree(merge(base, head))
    attest(existing_pr, base.sha, head.sha)

merge_bot:
    author_or_approval_ok =
        existing_author_or_approval_rules
        OR valid_attestation(existing_pr, current_base.sha, current_head.sha)
    require author_or_approval_ok AND all_other_existing_checks
```

`Assisted-by: Codex (GPT-6.3 Astra)` · pseudocode, references
