From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All uses of StartLimitInterval in NixOS are wrong
Date: Tue, 20 Nov 2018 00:29:05 +0000
Message-ID: <45786.c440091879@nixpkgs.nixlore.dev>
In-Reply-To: <45786@nixpkgs.nixlore.dev>
References: <45786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45786#issuecomment-440091879
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cyounkins Nice find, I agree with the suggestion.

We should probably also try and make usage of `StartLimitInterval` in the old section emit a warning when it's used, as having it in the new section has the benefit as mentioned:

> This way we can enforce the start limit much earlier, in particular before testing the unit conditions, so that repeated start-up failure due to failed conditions is also considered for the start limit logic.
