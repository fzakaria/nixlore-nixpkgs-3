From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package upgrades: Request link to changelog in commit message?
Date: Sat, 17 Nov 2018 00:31:35 +0000
Message-ID: <50483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50483
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***Note: The discussion appears to be at a state of everyone agreeing that putting a `Changelog` tag in the commit is a bad idea. See eg. https://github.com/NixOS/nixpkgs/issues/50483#issuecomment-439603594 for an alternative way to put the same information at a correct place.***

-----

### Issue description

It is currently quite hard to know what exactly changes during package bumps when reviewing the commits, be it during a PR review or after-the-fact, when re-reading the commits, as there is often no link to a `Changelog` file easily accessible.

If the `Changelog` was necessarily present, it'd mean that reviewers could easily go and read it to check whether an update needs backporting (eg. whether it fixes security issues). It'd also make it much easier for people who follow the git history of nixpkgs to figure out what changed in a package update, without having to scout the web for a Changelog.

### Proposed solution

Request that every package bump include, in its commit message, `Changelog: [url of the changelog]`, or `Changelog: none` if upstream doesn't provide a Changelog.

This is a policy change, and will likely require quite some time to get all reviewers to check for the presence of the `Changelog` tag.

### Future work

@GrahamcOfBorg can be useful here by adding a check for commits that have `->` in their title, checking for a `Changelog` tag. However, it should not display as a failed check if it's absent, as the “`->` in the title” heuristic may catch non-upgrade commits.

It may also be possible to, later on, request that people who submit PRs add in a `Security fix: [CVE or URL list]` or `Security fix: none`, to make it easier for specifically security fixes. I didn't propose this straight away because it requires potentially more work to figure out, and sometimes the security fixes aren't even known at the time the update is made.

Finally, this is part of a long-term plan of mine to revive the “Security fixes from 20xx-xx-xx” series, by making it easier to figure out which commits introduce security fixes.

### Alternatives

It would also be possible to request a link to the changelog in a `meta.changelog` field, but changelogs may change location between versions, so it wouldn't be a good place to put it in if we want automated tools to check that the Changelog link is always up-to-date.

On the other hand, requesting it to just always be present in the commit message, even if it is the same Changelog as the previous one, means that there must always be a conscious effort of searching for it.

### Drawbacks

It's more burden when bumping a package, as it also requires fetching the Changelog. This could be mitigated by actually adding a `meta.changelog` item that would hold the link to the Changelog, for packages for which it is known not to change often.

What do you think about it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50483
