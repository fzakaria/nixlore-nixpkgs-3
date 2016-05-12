From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wine-unstable: 1.9.7 -> 1.9.11; add optional dependencies; opencl-icd: init; refactor flags
Date: Thu, 12 May 2016 00:40:44 +0000
Message-ID: <15367.c218630209@nixpkgs.nixlore.dev>
In-Reply-To: <15367@nixpkgs.nixlore.dev>
References: <15367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15367#issuecomment-218630209
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's indeed much but it also depends on whether what's gotten into closure is usually installed with Wine anyway or not. My guess is that  `glib` and `gtk3` may be the main space eaters (and certainly not all Wine users would have them). Try to disable them and see what happens -- if it indeed helps let's move them behind flags.
