From: "mstrm" <mstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vlc: use libsamplerate
Date: Fri, 18 Sep 2015 08:44:01 +0000
Message-ID: <9911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9911
X-GitHub-Login: mstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that vlc sounds quite bad in some circumstances, because it uses "ugly_resampler" as shown by: vlc -vv somefile.mp3 2>&1 | grep -i resample 
this changes sample rate converter to libsamplerate.

I have tested this and it works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9911
base-commit: 4eadb3f154368ea9e5dd50d54a2a80bae52b8c81
