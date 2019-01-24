From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Thu, 24 Jan 2019 16:00:14 +0000
Message-ID: <44047.c457250444@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-457250444
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extending @timokau's comment a bit:
Especially when [looking at the history](https://github.com/NixOS/nixpkgs/search?q=wrapGappsHook&type=Commits) and how often packages somehow broken, because `wrapGAppsHook` wasn't there, I'd also favour fixing this in our version of `qt` itself, rather than in a wrapper.

There might be users not very deep into packaging for NixOS (so for sure don't know about the wrapper) trying to get binaries linked with qt to work - it would be good if qt just did the right thing (tm).
