From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.3.1 -> 1.4.0
Date: Fri, 11 Oct 2019 19:12:17 +0000
Message-ID: <70469.r300878083@nixpkgs.nixlore.dev>
In-Reply-To: <70469@nixpkgs.nixlore.dev>
References: <70469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70469#pullrequestreview-300878083
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, just did a review and addressed some minor issues. I deployed the current state onto my personal homeserver to check if I encounter any regressions. @pacien @Vskilet please review.

Regarding my changes:

* it seems as `account_threepid_delegates` is simply a block which takes an email and a `msisdn` value (or am I missing something here?)
* Dropped the deprecated `trusted_third_party_id_servers`. People will now get a meaningful error message when using this and upgrading to matrix-synapse 1.4.0.

It would be awesome if the merger of this PR would squash all commits into a single commit with a `Co-Authored-by` statement for @pacien and me.

@NixOS/backports @Ekleog @pacien  I'd propose to backport this even though it contains breaking changes: the old behavior for email activation (which used to rely on `trusted_third_party_id_servers`) will be disabled on hosted identity-servers (matrix.org, vector.im) in December 2019 (https://matrix.org/blog/2019/10/03/synapse-1-4-0-released), so the old behavior can't be supported after that.

Also, people should notice the change as `mkRemovedOptionModule` already raises an evaluation error, right?
