From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/skel is not being used for createHome
Date: Sun, 21 Apr 2024 05:44:48 +0000
Message-ID: <33586.c2067915400@nixpkgs.nixlore.dev>
In-Reply-To: <33586@nixpkgs.nixlore.dev>
References: <33586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33586#issuecomment-2067915400
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of issue spring cleaning, I came by this issue.

The two implementations were both rejected. I dont know of other efforts for having mutable files as initial content for newly created home dirs. I still see both implementations as viable solutions to this issue.

There was [a workaround mentioned](https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-605695857) to avoid Nix from creating the homedir instead let pam take over this task. Counter-intuitively pam does support having a skel directory. The average user just won't come up with such a solution on their own 😅.

An alternative to a clean solution is settling with the pam-workaround and marking this issue as wontfix so that is can be closed, just to make it explicit.

Keeping this open while no other solutions seem possible doesn't make sense anymore.

@edolstra could you give your opinion? Or mention another maintainer to decide on this?
