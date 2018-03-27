From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fixed GLib-GIO-ERROR
Date: Tue, 27 Mar 2018 10:18:51 +0000
Message-ID: <37587.c376473427@nixpkgs.nixlore.dev>
In-Reply-To: <37587@nixpkgs.nixlore.dev>
References: <37587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37587#issuecomment-376473427
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vidbina Thanks for your comment :) The answer is actually pretty simple, I just wasn't aware of `wrapGAppsHook` (should probably be documented in the `nixpkgs` manual).

Using `wrapGAppsHook` for this is a better solution (but obviously the old solution worked fine as well) and might fix some other/future potential errors as well (like you've stated). I've changed it in 9a4871ad826f767992823c6ac385e96d12fb7af0. I've used it a bit differently to avoid creating two wrappers (or even three, if it wraps the existing wrapper and the binary).
