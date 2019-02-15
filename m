From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] all-packages.nix: move defaults to package files continues
Date: Fri, 15 Feb 2019 23:01:22 +0000
Message-ID: <55732.c464238000@nixpkgs.nixlore.dev>
In-Reply-To: <55732@nixpkgs.nixlore.dev>
References: <55732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55732#issuecomment-464238000
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg seems to think `direwolf` has changed for darwin. Though it's something that fails to instantiate here, and looked unrelated?

* * *

In the GitHub interface, in the list of checks from ofborg, the *Details* link on the **grahamcofborg-eval** line will point to a gist with the list of changed attributes.

> ![image](https://user-images.githubusercontent.com/132835/52888577-3cdd7c80-314a-11e9-8721-905ba629fb09.png)

 * https://gist.github.com/GrahamcOfBorg/1b330209e4adba893480a7741b19b23e

(There is an annoying bug in GitHub where a merged PR will add a bogus Details link to all lines, even those without a Details page to link to.)

In case you're ever curious what ofborg saw. [This](https://github.com/NixOS/ofborg/blob/344f94bede604849cada1caf65fc667e1d29c107/ofborg/src/tasks/massrebuilder.rs#L203) might be a good place to start checking how it sniffs changes. (Most of the implementation is in [outpathdiff.rs](https://github.com/NixOS/ofborg/blob/344f94bede604849cada1caf65fc667e1d29c107/ofborg/src/outpathdiff.rs).)
