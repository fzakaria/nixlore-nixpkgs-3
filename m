From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zotero. Flaky build inputs due to hammering archive.org
Date: Thu, 31 Dec 2026 00:23:49 +0000
Message-ID: <609634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609634
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

A [recent change](https://github.com/NixOS/nixpkgs/commit/7e58c6c0c29f412568f0cbdf37d5779bee99c0d0) introduced `firefox-onecrl` as a dependency for the `zotero` package. However, by the very nature of the dependency (a TLS revocation list), it is bound to change suddenly and often (as it should).

Rather than having to constantly bump this dependency in nixpkgs, the PR opted to pin it to an old version, mirrored on archive.org. This has the very unfortunate side-effect of hammering their servers, and causing my build process to error out with a HTTP 429 error

I can still access archive.org using my browser, so I think the fact that the file is being requested by the same `fetchurl` user-agent by loads of NixOS users around the world that is being flagged as suspicious. It could still be my particular computer that got the short end of the stick and my IP banned, but I don't believe so (unless my system uses more packages hosted on archive.org?).

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

It _should_ try to build it, but I don't find it using the search. Worth double checking.

### Relevant log output

```console
error: Cannot build '/nix/store/i9yq233kaqsyqkg8c66jaigkxpkg701h-zotero-10.0.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4x5w58gaabk2f8qj4yjw7ap42cv2a5fd-zotero-10.0.10
error: Cannot build '/nix/store/6a1219xrl23ram39mwfyfays9a9vbl8g-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vmz4gdb2pgzlxb7dxlm88zjjn2r87l3n-user-environment
error: Cannot build '/nix/store/bb6wwlzrr4kx2cf8hx4isv93v7cfx9w4-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vgndjncdnc333czjkinqdsq8qbrxpzld-etc
error: Cannot build '/nix/store/1prb4153zlbijnj0rdx1kj4z14yy6m11-nixos-system-ringholm-26.11.20261230.02a9f7a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5mm7gz9gb58b3pzaxszh71ymkd4r88x3-nixos-system-ringholm-26.11.20261230.02a9f7a
┏━ 5 Errors: 
 ⋮ 
┃        >                                  Dload  Upload  Total   Spent   Left   Speed
┃        >
┃        >   0      0   0      0   0      0      0      0                              0
┃        > curl: (22) The requested URL returned error: 429
┃        > Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.
┃        >
┃        >   0      0   0      0   0      0      0      0                              0
┃        > curl: (22) The requested URL returned error: 429
┃        > Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.
┃        >
┃        >   0      0   0      0   0      0      0      0                              0
┃        > curl: (22) The requested URL returned error: 429
┃        > Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.
┃        >
┃        >   0      0   0      0   0      0      0      0                              0
┃        > curl: (22) The requested URL returned error: 429
┃        > error: cannot download firefox-onecrl from any mirror
┃        For full logs, run:
┃          nix log /nix/store/lg7qyyhd1ahjv5zzzjmw76mlms71mq4j-firefox-onecrl.drv
```

### Additional context

This is obviously not sustainable, and pinning the CRL to an old version (already nearly two months out of date) defeats the whole purpose of having it.

But I understand that it's done this way since the XULRunner build script bakes the file into the blob it creates, so without major patching of the way the upstream program reads the contents, doing a sporadic bumping ever so often is better than nothing. That said, in terms of effort, updating the hash would be equivalent to just downloading a stable copy of the file and adding it to the nixpkgs repo, and would prevent the flakiness.

From what I have seen, other packages have managed to streamline similar chores using some sort of scripting using `passthru` attrs (though I have no clue how it works; I think I remember Emacs doing something of the sort for pulling in up-to-date listings of ELPA modules). Could that automate it, so that the changes published by Mozilla immediately trigger a new version of the package with an up to date list?

---

By the way, I noticed that the Internet Archive actually modifies the contents of the file to make all the URLs therein relative to web.archive.org. I don't know if this leads to extra lookups going to their website or if all the URLs are purely for documentation purposes (I see many Bugzilla links, for example). In any case, the package should fetch the actual original file, and not the mangled version! To get around it and get the raw data, as captured, you [apparently](https://wiki.archiveteam.org/index.php/Wayback_Machine#Downloading_pages_from_the_Wayback_Machine) need to add the string `id_` right after the timestamp, like so: 

```
https://web.archive.org/web/20261107133341id_/https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.05 (Yarara), 26.05.20261211.d80303f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/rj1bi35r2r56m04mrrcyi7y59s7kpr0n-source`

### Notify maintainers

@mynacol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/609634
