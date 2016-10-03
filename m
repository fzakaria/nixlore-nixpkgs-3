From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Optionalize more kernel features
Date: Mon, 03 Oct 2016 18:22:36 +0000
Message-ID: <19194.c251184263@nixpkgs.nixlore.dev>
In-Reply-To: <19194@nixpkgs.nixlore.dev>
References: <19194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19194#issuecomment-251184263
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we don't have a structured kernel config so `extraConfig` must be used to disable features. However, when I add `SOUND n` for example to `extraConfig`, it will error out at build time, because the config options without questions marks (e.g. `SND_DYNAMIC_MINORS`) unconditionally select `SOUND`. Adding question marks turns them into recommendations, so that if `SOUND` is enabled they will also be set, but preventing an error if the user tries to disable `SOUND`.

I've scoped this PR to features which are clearly not required to run NixOS, so making them recommendations instead of required lets me disable them in my kernel, making it more customizable. A structured config would be better, but this is still useful in the short term.
