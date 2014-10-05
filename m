From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Minecraft sound with Pulseaudio
Date: Sun, 05 Oct 2014 17:53:03 +0000
Message-ID: <4388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4388
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using PA, I would get no or choppy sound. Switching to padsp rather than aoss fixes it.

I was careful not to change the default pulseaudio derivation as not to trigger Chromium rebuilds.

It would be better if we could get the Minecraft OpenAL to work with PA, but Minecraft supplies its own OpenAL, which we might have to somehow prevent it from doing. Running in padsp is just much easier. :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4388
base-commit: fca51849ecf12dd46b2c872c73140e3f1f4675db
