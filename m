From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussion: Usage of gn in Nixpkgs + Chromium dependencies
Date: Fri, 17 Apr 2020 20:34:08 +0000
Message-ID: <85457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85457
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue results from the following discussion: https://github.com/NixOS/nixpkgs/pull/83290#issuecomment-615382049

## Open questions

- Should we even package `gn` in Nixpkgs?
- How do we know when to update `gn` and to which version (since there are no tagged releases), if we don't base it on the current Chromium release (stable channel)?
  - Personally, I'd base the `gn` version on the version that is currently required by Chromium stable (even if we wouldn't use it to build Chromium)

## Related Chromium questions

- Should we use `gn``from Nixpkgs to build Chromium (83290#issuecomment-615382049)
- Generally: Which Chromium dependencies should be re-used from Nixpkgs and which should be built from the tarball?
  - AFAIK most distributions are somewhere between building everything from the Chromium sources and re-using all system libraries
  - Should we use (i.e. trust) pre-built binaries for some dependencies (like `gn`)
- Should we backport `gn` updates to the stable channel or override the `gn` version for Chromium (if we'd use `gn` from Nixpkgs)

cc `gn` maintainers: @stesie @matthewbauer

PS: Personally I don't have a strong opinion here. I'm fine with the current situation, but I also wouldn't mind if we wanted to change something (though I cannot guarantee that I'll have time for the necessary Chromium changes - PRs are obviously welcome).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85457
