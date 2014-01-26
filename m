From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable support for speechd in mumble .
Date: Sun, 26 Jan 2014 21:29:52 +0000
Message-ID: <1606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1606
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am experiencing issues with mumble.
The problem is that when I start mumble the speech-dispatcher starts
speaking/playing that it can't load the modules. This makes mumble unusable
because I want to talk to people.

The problem is that mumble automagicaly loads the speech dispatcher. Which is
responsible for the text to speech if a user sends a text message. Disabling
text to speech in mumble does not help because speech dispatcher is
initialized before that.

The issue to the core problem is to fix speech dispatcher and build it with at
least one of the modules. See #1287

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1606
base-commit: 3901d21c80f16ddf789fbdad5748eee99b1799f5
