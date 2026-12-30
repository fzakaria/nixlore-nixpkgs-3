From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: run in an FHS env on Linux
Date: Wed, 30 Dec 2026 04:32:25 +0000
Message-ID: <587352.c8209955409@nixpkgs.nixlore.dev>
In-Reply-To: <587352@nixpkgs.nixlore.dev>
References: <587352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587352#issuecomment-8209955409
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia I'd like to see esp-idf packaged too, but I haven't spent much time looking into it. Device configs can pick any of 17 stable releases from 5.4.3 to 6.1.1, so we'd need some way to package all of them. That's not a small task, and their toolchains would probably need patching or an FHS env themselves. ESP8266 also uses its own framework and compiler, which would also need packaging separately.

ESPHome does accept a copy of esp-idf through IDF_PATH, but only one. Maybe we could patch it to select the right version, but I haven't looked into that either. Even with esp-idf packaged, I don't believe it would replace the need for the FHS env.
