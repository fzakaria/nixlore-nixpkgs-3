From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Structured patches
Date: Sun, 03 Jun 2018 10:07:26 +0000
Message-ID: <39392.c394151197@nixpkgs.nixlore.dev>
In-Reply-To: <39392@nixpkgs.nixlore.dev>
References: <39392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39392#issuecomment-394151197
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that we should migrate patches, and standardize on special function that automates the logic.

##### The main idea:
Is to direct people to use special function that requires by itself to provide:
* Functions:
  * `nixPatch` - Nix specific;
  * `cvePatch` - ones that should be removed after CVE fix sees upstream release;
  * `tmpPatch` - ones that fix current problem and should be removed in the future;
  * `permanentPatch` - for old stalled projects that can/should be patched forever.
* `description` value of what is patch is for, and when to remove it || `cve`).
* `url` to fetch patch.
* `sha256`.

Optional:
* `from-thread` to where discussion on patch happened
...

---

##### Patches for stalled projects

From my experience of cleaning-up patches for HandBrake, it had a bundle of patches for dependencies that are old stalled projects. And some of that patches where very legitimate, so it is sane to apply them to those old projects forever.

So, for `permanentPatches`, I want to say - it is a good idea to have local copy of these patches in the tree:
* These patches come from variety of places, and disappear from internet easily.
* Old projects can gather number of patches. Patches on same files can conflict. We modify them to work together, and store them locally.
* So on `fix` tag function should use locally stored file, but also require to provide a link to the thread it came from.

---

So, result is something like this:
```nix


# For patches that should hit upstream/be resolved in the future
tmpPatch {
  description = "Fixes this";
  until = "Until this happens";
  from-thread = "https://patchnet.com/lets-fix-this";
  url = "https://patchnet.com/this_is_solved.patch";
  sha256 = "sha256";
}


# For patches that cover CVEs
cvePatch {
  cve = "CVE-555";
  until = "Until this happens"; <- optional
  url = "https://patchnet.com/cve-555.patch";
  sha256 = "sha256";
}


# If we patch old project that still used today (like `ffmpeg 0.10` used by `spotify`, `a52dec` used by `handbrake`...).
permanentPatch {
  description = "Fixes this";
  file = "./patch-good-old-project.patch";
  from-thread = "https://fidonet.ozzmosis.com/echomail.php/c_plusplus/25ff8d7f8ff9ff50.html";
}

```
Since specific patches have according specific functions, that automagically requires to provide according form and information. The review process and maintenance of patches become easy, and we can do drive-by maintenance of patches.

To migrate we can use placeholder values and set all patches as `tmpPatch {}`. And from that time people would populate information and maintain patches on the go.
