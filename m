From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: Ignore shutdown/crash if not booted
Date: Wed, 06 Nov 2019 15:18:30 +0000
Message-ID: <72899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72899
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Condition seems to be inverted. Crash and shutdown only make sense, when
the machine is booted; i.e. we return immediately otherwise.
In the Perl test driver this is:
```pl
    return unless $self->{booted};
```

I hope that the ported tests get properly reviewed, as not to cause to many false positives and failing tests.

cc #72828 @tfc @flokli  @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72899
base-commit: eeba5c8e0dbd560bbf206d28c1566e1e6c3025eb
