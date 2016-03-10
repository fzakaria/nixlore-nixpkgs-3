From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use HTTPS for all URLs
Date: Thu, 10 Mar 2016 11:08:21 +0000
Message-ID: <13809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13809
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some searching for previous discussion on this, but it's hard to search for, so let me know if there is some.

We should use HTTPS for all URLs (for URLs that aren't available over HTTPS, we should push the webmasters to adopt it ASAP). Unfortunately, there are a lot of URLs to change (see below).

I'm going to start by working on the generated URLs first, e.g. inside emacs packages, because these take up a huge chunk of the load and can be remedied with little effort. However, there are lot of other URLs that will likely require individual attention, so I thought it would be nice to open a tracking issue to keep tabs on progress.

Is a check for this something we should add to the `CONTRIBUTING.md` or the pull request template?
### Steps to reproduce

```
$ cd workspace/nixpkgs
$ grep -r 'http://' * | wc -l
```
### Expected result

```
0
```
### Actual result

```
24415
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13809
