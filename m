From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Tue, 12 Feb 2019 08:47:02 +0000
Message-ID: <17126.c462670525@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-462670525
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AMDphreak replying here to messages from both threads to make this detailed explanation a bit more findable.

### Set-theoretical arguments

It is easy to misread this argument to imply that packaging malware (including a variety password-collecting and exfiltrating payloads, not just the general penetration-testing-optimised exploits that we sometimes do package) in the main repository is a good idea. I won't try to engage this part of your arguments because apparently I am misreading something.

### Re: what is easy and what is hard to implement/use (and is there a rationale)

What I was saying in the new separate issue is: there are things that are easy to set _as the global default_ and there are things that are easy to _override_; then there are things that are easy to _set_ and things that are easy to _verify_.

Note that Nixpkgs does not have any special status from Nix language point of view, this is an important fact.

It is easy to allow unfree packages globally and it is easy to disable them in the current sense, as in «touching them throws an error immediately, so nix-env ignores them». The «nix-env shows that package names and descriptions but installation requires opt-in» is probably recognised as better than the current situation by a vast majority, but is harder, and there is no real incentive for people writing most of the code to put in all that debugging effort.

It is easy to override a value for a _single_ way of importing Nixpkgs. A typical NixOS system imports Nixpkgs in at least _three_ ways (sometimes more, we are trying to clean that up). Atypical use might include additional ways, but these are easier for the user to enumerate because they were added intentionally. System rebuild, installation of packages as root and installation of packages as user can use three different Nixpkgs config sets naturally. This is natural just because the import of Nixpkgs happens in different envirnoments.

Note that a non-NixOS system with Nix might still have the user/root distinction.

Therefore if a user wants to have a whitelist of unfree packages, or forbid them completely, there are multiple situations to override.

Moreover, it is not completely trivial to check if you have found all of the situations. As I said, from time to time we end up having some remiports of Nixpkgs with yet different settings done behind the scenes (which is something to clean up, but it does happen).

Therefore, it is easy to set globally any zero-nuance policy, and it is easy to override the policy in a specific case, and it is easy to see if that specific case works — but it is hard to see if you override _all_ existing cases. The people writing the code do care about tightly controlling installation of unfree software on their machines, so the default will make this tight control easy.

Also note that making sure that our documentation on _enabling_ unfree software is correct is easy — people will complain (and submit fixes) if it gets out of date. Checking the instructions on _disabling_ is a more involved task. So while the unintuitiveness of enabling unfree software lasts until reading the proper part of the manual, complexity of disabling doesn't go away even for experienced Nixpkgs developers.

In addition to this minor question of functionality desired by people currently writing the code being feasible without constant effort, and to already mentioned legal issues, the unfree software is and always will be supported in a technically inferior way in Nixpkgs, because our main strategy of achieving various useful properties of Nix relies on build-time infrastructure. Redefining installation prefix during the build is cleaner and more predictable and works better than binary patching.

### Technical quality of support

As for attracting more users — we currently have bottlenecks in proper onboarding of users who share our view of unfree software (possible, but requires deliberate decisions) and who succeed in reading the manual (there are things to improve to make sure they find the manual they need, not a random of the three major official ones) and who are in favour of opensource development model.

### Philosophy

Users who put higher value on unfree software than our current user base (and are also not experienced enough to easily navigate our documentation) need the technically weaker part of Nixpkgs to work well. They are harder to support well, and will take more time to become qualified enough to contribute.

People who share pro-free-software philosophy are more likely to become eager and qualified contributors. We need them. The filtering of allies by mutual tolerance of project-relevant philosophical values has externalities. Some of these externalities are positive.

(And yes, I think I know of multiple Nixpkgs forks that go on for years — if you think you can attract users by making some technically small policy changes, you can try…)
