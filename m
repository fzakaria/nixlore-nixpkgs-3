From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZERO Hydra Failures 20.03
Date: Mon, 17 Feb 2020 22:26:23 +0000
Message-ID: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# ZERO Hydra Failures 20.03

**Jobsets**: 
* https://hydra.nixos.org/jobset/nixos/release-20.03
* https://hydra.nixos.org/jobset/nixos/release-20.03-aarch64
* https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-20.03-darwin
* https://hydra.nixos.org/jobset/nixpkgs/staging-20.03

## Mission
Every time we branch off a release we stabilize the release branch.
Our goal here is to get as little as possible jobs failing on the release-20.03 jobset.
I'd like to heighten, while it's great to focus on zero as our goal, it's essentially to 
have all deliverables that worked in the previous release work here also.

## How many failing jobs are there?
At the opening of this issue we have the main jobset at [**1204**](https://hydra.nixos.org/eval/1570712) failing jobs, `x86_64-darwin` at [**1384**](https://hydra.nixos.org/eval/1571024), and `aarch64-linux` at [**7482**](https://hydra.nixos.org/eval/1570800).

The first [evaluation of 19.09](https://hydra.nixos.org/eval/1541512) had **1654** failing jobs.
So we're actually starting off with slightly less failing jobs compared to the last release.

## How to help
1. Select an evaluation of the [release-20.03 jobset](https://hydra.nixos.org/jobset/nixos/release-20.03) by #id
![Screenshot from 2020-02-08 15 20 41](https://user-images.githubusercontent.com/28888242/74192260-31207b00-4c23-11ea-8540-09fd77fb66fb.png)

2.  Find a failed job ❌️ 
![Screenshot from 2020-02-08 15 26 47](https://user-images.githubusercontent.com/28888242/74192277-3978b600-4c23-11ea-9f35-19a3988dd502.png)


3. Work out why it's failing and fix it

4. Pull Request the fix

Generally the job fails on master also, you can verify that on Hydra - example URL: https://hydra.nixos.org/job/nixpkgs/trunk/bash.x86_64-linux.
That means most PR's should be targeted on `master` or `staging` for mass rebuilding changes.

Always reference this issue in the body of your PR:
```
ZHF: #80379
```

5. Backport it to release-20.03 or staging-20.03.

Details on that are in [CONTRIBUTING](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes).
Please ping @NixOS/nixos-release-managers on the PR.

## Packages that don't get fixed
The remaining packages will be marked as broken before the release (on the failing platforms).
You can do this like:
```nix
meta = {
  # ref to issue/explanation
  # `true` is for everything
  broken = stdenv.isDarwin 
};
```

[These are the utility flags used to test the type of platform](https://github.com/nixos/nixpkgs/blob/5d4821141bde599d6e40c14049b0d23bfc367b57/pkgs/stdenv/generic/default.nix#L135
).

## Closing
This is a great way to help NixOS, and it was some of my earliest contributions.
Let's go ✌️

 ✨️ worldofpeace

cc @NixOS/nixpkgs-committers @NixOS/nixpkgs-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80379
