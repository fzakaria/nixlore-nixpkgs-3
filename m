From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.4.5 -> 1.5.0
Date: Fri, 01 Jan 2027 08:42:30 +0000
Message-ID: <605407.r6582228898@nixpkgs.nixlore.dev>
In-Reply-To: <605407@nixpkgs.nixlore.dev>
References: <605407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605407#pullrequestreview-6582228898
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101084230.EQDCkL95ld2ozGoXo8TvYcI-Xqzpk0c5hV9p3xRnC2Q@z>

Changes requested.

Please resolve the conflict.

---

Share my small finding here, I'm not acting against any PR.

I saw Bun already had an `updateScript` like most packages, which should make updates fast due to `r-ryantm`. However, I find we still need to wait for months for Nixpkgs to catch up Bun's newest release. I fetched the updater logs and had a surprising finding: the updater is not working mostly because humans are also making PRs around Bun!

The logic of the updater:

- Run the `updateScript` of the package to produce an update.
- It checks whether there's already an open PR mentioning this package.
- If there's one, it **drops the update** despite it has already produced one.

Nix committers (the ones who can merge PRs in Nixpkgs) seems to especially favor the PRs made by `r-ryantm`. However human PRs often wait weeks to months. Package maintainers can also self-merge `r-ryantm` PRs without committers.

So the reality is the opposite of how most people believe. Manually opening an update PR often means blocking the auto-updater and waiting months. While doing nothing makes `r-ryantm` work and an auto-update can merge within days.
