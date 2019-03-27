From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add textlint rules and plugins
Date: Wed, 27 Mar 2019 23:00:20 +0000
Message-ID: <54443.c477379196@nixpkgs.nixlore.dev>
In-Reply-To: <54443@nixpkgs.nixlore.dev>
References: <54443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54443#issuecomment-477379196
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All these packages are so-called "plugins" of `textlint`, each one is an `npm` module, and I believe they are loaded dynamically at runtime. There is more documentation here: https://textlint.github.io/docs/plugin.html

I'm not exactly sure how plugin discovery works...I've never used `npm` before. Hopefully it doesn't actually require `npm` to exist in order to wire in the plugins. I believe this is where rules are loaded in `textlint`: https://github.com/textlint/textlint/blob/master/packages/textlint/src/engine/textlint-module-loader.ts
