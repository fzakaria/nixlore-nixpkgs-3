From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulumi-bin: 3.268.0 -> 3.283.0, add updateScript
Date: Tue, 10 Nov 2026 21:48:38 +0000
Message-ID: <560914.r5849946796@nixpkgs.nixlore.dev>
In-Reply-To: <560914@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914#pullrequestreview-5849946796
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110214838.K4jQ1hWNxbY7gM6kyay8FD4mLelgg-Ro7a7D1CPO1kQ@z>

Changes requested.

(Picked a random PR to review; I try to review at least one for every PR I raise.)

A couple of very minor comments on the code changes, and some more substantive ones on the overall PR.

I think there are at least three separate changes here. I think it's reasonable for them to all be in the same PR, but they should be separated out into different commits:

- Remove the equinix-metal plugin
- Remove the requirement for `gh` in the update script
- Add the update script as `passthru.updateScript`

I'd also suggest two more changes:

- Run the update script now and include the results in this PR, in particular including any downgrades, so the reason for the downgrades is clearly associated in the Git history with the commit that actually causes them.
- Add a release note about the change, since this is a backwards-incompatible change, particularly if anyone is relying on the equinix-metal plugin.
