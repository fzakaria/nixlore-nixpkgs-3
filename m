From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 23:20:53 +0000
Message-ID: <45717.c417138757@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417138757
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **NOTE**: *This comment has to be read with the express idea that the changes are assumed to be correct and wanted with regards to deprecation and the features, please do not reply derailing this comment if the assumption does not hold. Thank you*

I hateopinion how this commit changes too much at the same time. This looks like an omnibus PR, built in a way to hide an agenda into innocuous changes.

What I'm referring to mainly is how disconnected some of the changes are.

My opinion is that this should be split into changes going per topic. Follows my understanding and interpretation

##### Subject 1 [unnamed]

I'm pretty sure this is a unit, and it's all fine to go together. I would probably have made the related changes  in one-commit per change just because, but then this becomes noisier in commits for no real value (so a +1-1 on that last sentence).

 * `system ==> stdenv.buildPlatform.system`
 * `stdenv.system ==> stdenv.buildPlatform.system`
 * `buildPlatform ==> stdenv.buildPlatform`
 * `hostPlatform ==> stdenv.hostPlatform`
 * `targetPlatform ==> stdenv.targetPlatform`

##### Subject 2: Improving an existing deprecation message

(If the improved message requires the changes from subject 1, it should be opened in relation to that change.)

 * `isArm ==> isAarch32 # Already done during 18.03 but message improved`

##### Subject 3: Deprecate use of string `configureFlags`

This one AFAIUI does not relate at all to the two previous subject. This is another PR. This should be handled separately, with a different technical discussion.

 * `configureFlags = "--foo --bar"; ==> configureFlags = [ "--foo" "--bar" ];`

 * * *

> PRs are not threaded, discussing disjointed changes, or having parallel discussion can quickly become arduous. Splitting the PR would at least keep the technical side of the discussion easier to follow.
