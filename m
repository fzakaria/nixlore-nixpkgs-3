From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: init at 81.0.4044.92-2
Date: Fri, 24 Apr 2020 11:25:28 +0000
Message-ID: <76082.c618954927@nixpkgs.nixlore.dev>
In-Reply-To: <76082@nixpkgs.nixlore.dev>
References: <76082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76082#issuecomment-618954927
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My delayed opinion (disclaimer: probably not really constructive, feel free to skip)

---

tbh I'm not sure if https://github.com/NixOS/nixpkgs/pull/76082#pullrequestreview-335436810 was a good idea (cop-pasting the Chromium expression instead of overriding it) because:
- I consider it a bad practice in general
- It might be more difficult to track the differences
  - But maybe not since we have good `diff` tooling :)
- Both expressions are likely to diverge over time if we aren't careful, resulting in unnecessary/unintended functional differences
- If `ungoogled-chromium` isn't actively maintained, I'll quickly fall behind and get insecure
  - E.g. currently it's already one patch release behind

But at least it doesn't make maintaining `chromium` more difficult than it already is :)

But I'm too late with this comment (sorry about this delayed note) and who knows, it might be better the way it is anyway.

---

@squalus I'd suggest the following to maintain this (I'm the current `chromium` maintainer):
- Regularly check for differences, e.g. with:
  `git diff --no-index pkgs/applications/networking/browsers/{,ungoogled-}chromium`
  - E.g. currently there are VA-API, `flashplayer-ppapi`, and version differences
  - Re-using changes from `chromium` will likely help you avoid build failures (I generally try to fix them in advance via testing the `beta` and `dev` channels as well)
- I can ping/notify you on `chromium` PRs if you want
- If possible ping/notify me about changes that make sense for `chromium` as well so I can re-use them
  - I.e. we'll try to "cherry-pick" changes in both directions
- Maybe find a second maintainer, e.g. for NixOS stable (backports) and as fallback

Also: Thanks for adding this package and good luck! I'm looking forward to a successful cooperation :)
