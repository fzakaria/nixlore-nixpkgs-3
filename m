From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 29 May 2019 10:57:25 +0000
Message-ID: <61321.c496888340@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-496888340
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we are reaching the point where we can consider merging (and retargeting to staging once we are happy).

@flokli and I  worked on an issue with the NixOps feature `autoLuks`. Adding the `_netdev` mount option did fix the issues we were observing. I added a commit to this branch that detects NixOps usage of the feature and warns the user. The warning can be disabled with a newly introduced flag. We opened issue #62211 for deprecating the issue. In a call with @grahamc he suggested breaking it on stable so we get some early feedback. I propose backporting my change that introduced the (light) breakage once this reached master.

Additionally I opened a PR (https://github.com/NixOS/nixops/pull/1156) on NixOps that adds some safeguards there. It isn't merged and probably wont be for a while. Removing the feature might be the better way to go.

I'd like to encourage everyone involved in this to revisit the changes. Run a test machine/VM/… to make sure this will be a smooth migration. I can provide a binary cache if you trust me :-)

@petabyteboy did you run into any more troubles?

@Mic92 / @fpletz: Whom shall I contact regarding access to the systemd fork?
