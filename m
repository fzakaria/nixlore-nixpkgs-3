From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide `hunspell` dictionary with `fr_FR.dict`
Date: Thu, 20 Sep 2018 08:36:10 +0000
Message-ID: <46940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46940
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #46779 I packaged an ibus-based completion method which heavily relies on hunspell dictionaries.
During the review iterations we realized that french didn't work[1].

When running `nix-locate fr_FR.dict` I get the following result:

```
languagetool.out                              1,198,614 r /nix/store/ssrsnyqy0972r1ppmc56yvxn7n1adkl2-LanguageTool-4.1/share/org/languagetool/resource/fr/hunspell/fr_FR.dict
```

It obviously seems as `hunspellDicts` doesn't provide a derivation which ships `fr_FR.dict`. The hunspell dictionaries for french we use are distirbuted by [dicollecte.org](https://dicollecte.org) which provides the variants `classique`, `moderne`, `reforme1990` and `any`[2].

As none of the reviewers speaks french, the PR has been merged as we didn't know a suitable solution[3], but in the long term french should be supported as well.

I'll need the feedback of a french native speaker, but for now I see the following solutions:

* Link `fr_$variant.dict` to `fr_FR.dict` in each derivation
* Choose the variant which suits best as a default (don't know which) and make it available as `hunspellDicts.fr-fr`.
* Use a different `fr_FR.dict` as default  (again, I don't know french, so I'm not qualified to take such a decision)

[1] https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422586464
[2] https://github.com/NixOS/nixpkgs/blob/856868d72c06fdb47180ec78dc197c6afd406bac/pkgs/development/libraries/hunspell/dictionaries.nix#L427-L467
[3] https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422764601

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46940
