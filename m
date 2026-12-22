From: "rlue" <rlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grimmory: needs kepubify + ffprobe on PATH
Date: Tue, 22 Dec 2026 17:27:28 +0000
Message-ID: <606042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606042
X-GitHub-Login: rlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222172728.TuT_OnssGvBLNbpMBVunA0DAZmc9RhnNNyr2H6eJJ6M@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

### What Grimmory needs

Certain functionality in grimmory requires `kepubify` and `ffprobe` executables on PATH:

* kepubify for optionally converting epubs to kepubs for upload to Kobo devices ([src](https://github.com/grimmory-tools/grimmory/blob/cb6151bfaf36a3fa88649f18fdd71d981134c108/backend/src/main/java/org/booklore/service/kobo/KepubConversionService.java#L22));
* ffprobe for extracting chapter metadata from m4b audiobooks ([src](https://github.com/grimmory-tools/grimmory/blob/cb6151bfaf36a3fa88649f18fdd71d981134c108/backend/src/main/java/org/booklore/service/reader/FfprobeService.java#L18)).

Java's `FileService.getSystemSearchPath()` = `"bin:" + Path.of(APP_PATH_CONFIG, "tools") + ":" + System.getenv("PATH")` (from `javap -c` on the 3.6.0 jar)

### What NixOS provides

* The package exposes them with `makeLibraryPath` ([pkgs/by-name/gr/grimmory/package.nix#L43-L48](https://github.com/NixOS/nixpkgs/blob/9d27407b07cc969f21057ea558a80c99bd0abe39/pkgs/by-name/gr/grimmory/package.nix#L43-L48), [L90-91](https://github.com/NixOS/nixpkgs/blob/9d27407b07cc969f21057ea558a80c99bd0abe39/pkgs/by-name/gr/grimmory/package.nix#L90-L91)).
* The module sets no `path` ([src](https://github.com/NixOS/nixpkgs/blob/9d27407b07cc969f21057ea558a80c99bd0abe39/nixos/modules/services/web-apps/grimmory.nix)), so the unit's PATH is only the systemd defaults (coreutils, findutils, grep, sed, systemd).

### Result

* Every Kobo sync download fails when kepub conversion is enabled. On the device, books show up in the library but stay at "pending download"/"Download".
* Audiobook metadata/probing hits the same lookup. (I didn't personally run into this; I only ran into the kepubify issue, but Claude surfaced the ffprobe one during the investigation.)

### Steps to reproduce

1. `services.grimmory.enable = true;`
2. Add an EPUB.
3. Enable Kobo sync and Kepub conversion.
4. `curl -i https://<host>/api/kobo/<token>/v1/books/<id>/download` OR:
   * point a Kobo at `https://<host>/api/kobo/<token>`
   * sync the Kobo
   * tap a book to download

### Expected behaviour

The KEPUB conversion runs and the book downloads.

### Screenshots

_No response_

### Relevant log output
```console
ERROR 1752729 --- [booklore-api] [t-handler-13808] o.b.service.book.BookDownloadService     : Failed to download kobo book 5549: Kepubify conversion failed: could not find kepubify binary
        at org.booklore.service.kobo.KepubConversionService.convertEpubToKepub(KepubConversionService.java:25) ~[!/:3.6.0]
        at org.booklore.service.book.BookDownloadService.downloadKoboBook(BookDownloadService.java:282) ~[!/:3.6.0]
        at org.booklore.controller.KoboController.downloadBook(KoboController.java:199) ~[!/:3.6.0]
        at org.booklore.config.security.filter.KoboAuthFilter.doFilterInternal(KoboAuthFilter.java:79) ~[!/:3.6.0]
```
### Suggested fix (package.nix)
```diff
     makeWrapper ${lib.getExe temurin-jre-bin-25} $out/bin/grimmory \
       --set APP_VERSION ${finalAttrs.env.APP_VERSION} \
       --set APP_REVISION ${finalAttrs.env.APP_REVISION} \
+      --prefix PATH : "${lib.makeBinPath [ kepubify ffmpeg-headless ]}" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
```
- `lib.makeBinPath [ ffmpeg-headless ]` resolves to the `bin` output (ffprobe).
- Optional cleanup: drop kepubify from the `makeLibraryPath` list (it has no `lib/`).
- A check in `nixosTests.grimmory` could assert `kepubify --version` succeeds under the unit's environment,
  or call the Kobo download endpoint.

#### Workaround
```nix
systemd.services.grimmory.path = [ pkgs.kepubify pkgs.ffmpeg-headless ];
```
### System metadata

- system: `"aarch64-linux"`
- host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6`
- nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@kraftnix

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606042
