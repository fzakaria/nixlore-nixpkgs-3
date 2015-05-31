From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: optionally enable pulseaudio
Date: Sun, 31 May 2015 11:54:36 +0000
Message-ID: <8087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8087
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround for https://github.com/kinetiknz/cubeb/issues/51 for me; the issue is very specific so I agree we may decide to leave it be. OTOH native support sounds nice to have anyway.

This would increase firefox's closure size with libpulseaudio, but if it's an issue it can be reduced to just headers and only for building -- Firefox doesn't link to it (I guess this should be done after split outputs merge, if I remember correctly it allows things like this). Also pulseaudio won't actually be used unless `config.pulseaudio` is set.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8087
base-commit: 6a3b25dbd3e1f3a7257bc34e97d51254392484c2
