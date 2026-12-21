From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libreoffice-voikko: init at 5.0
Date: Mon, 21 Dec 2026 17:02:59 +0000
Message-ID: <605616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605616
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Nixpkgs contains voikko-fi and libvoikko packages that provide free linguistic software and data for Finnish: https://voikko.puimula.org/

This new package (libreoffice-voikko) is a Libreoffice extension so that Voikko can be used in Libreoffice spellchecking. There are no other Finnish language spellcheckers available for Libreoffice.

GitHub page of this extension: https://github.com/voikko/libreoffice-voikko

This nix package was created with the help of GPT-6 Luna in Zed editor. I couldn't have done this without its help. I have reviewed and tested the code to the best of my knowledge and skills.

**Testing**

You can test the extension as follows:

From the Nixpkgs checkout, build the package:
```sh
nix-build -A libreoffice-voikko --out-link /tmp/libreoffice-voikko-result
```
For a test that won’t alter your normal LibreOffice profile, start LibreOffice with a temporary one:
```sh
mkdir -p /tmp/lo-voikko-profile
libreoffice -env:UserInstallation=file:///tmp/lo-voikko-profile --writer
```
In that LibreOffice window:

1. Open **Tools → Extensions**, choose **Add**, and select:
   `/tmp/libreoffice-voikko-result/share/libreoffice-voikko/voikko.oxt`
2. Restart LibreOffice if prompted.
3. In Writer, set the text language **Tools → Language -> For All Text → Finnish** and enable **Tools → Automatic Spell Checking**.
4. Try `kissa` and `kisssa`: the first should be accepted, while the second should be flagged, with `kissa` among the suggestions (right-click the flagged word).

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605616
base-commit: 4fbf1fd3dde0c91ced7f13d3243099c5cd40f965
