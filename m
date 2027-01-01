From: "Tohkie" <Tohkie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: steamcmd Curl requests to web.archive.org are now blocked
Date: Fri, 01 Jan 2027 19:03:53 +0000
Message-ID: <610250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610250
X-GitHub-Login: Tohkie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101190353.Si2iN1Lq9jF4s7oRPOuFl8JZwlbMKxOqmYmklSmsvsY@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. add `steamcmd` package to environment
2. rebuild the environment
3. encounter 429 error code

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
trying https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 429
Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 429
Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 429
Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 429
error: cannot download steamcmd_linux.tar.gz from any mirror
```

### Additional context

It is evident that web.archive.org is no longer accepting plain curl requests to their domain. Not too sure what direction should be taken but as it currently stands downloading the mirror via curl with default user agent set is being blocked. This goes for any machine/system.

Trying to run `curl https://web.archive.org/` shows this message: 

"Too many requests: Your request is being blocked because our system has flagged it as suspected abusive bot traffic that is degrading the performance of the Wayback Machine. We recognize this might be a false positive designation, that you might be a normal human and browser just trying to use our service. We apologize if that is the case. Please know we are actively working to provide better service to humans and block high-volume robotic traffic that is overloading our systems. We wish that was an easier task. If you would like us to look into this further, please email info@archive.org with your OS/Browser and this reference"

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 27.05 (Axolotl), 27.05.20261206.f13cc22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/5nkhmqz763hkvibmrjbwfapcvva1zmcx-source`

### Notify maintainers


@tadfisher 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/610250
