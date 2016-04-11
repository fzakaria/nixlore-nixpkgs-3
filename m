From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.36.1 -> 0.38.0
Date: Mon, 11 Apr 2016 08:11:16 +0000
Message-ID: <14587.c208218787@nixpkgs.nixlore.dev>
In-Reply-To: <14587@nixpkgs.nixlore.dev>
References: <14587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14587#issuecomment-208218787
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- This override looks unnecessary -- if it works, it's good to have it cleaned up.
- Maybe we want to add `withOgre` flag to MyGUI instead? This would avoid overriding it like this (which seems a bit ugly). That said, we can also just leave MyGUI as is (if I understand correctly, it would work) -- this would avoid building both versions on Hydra and potential two MyGUIs in user store.
- Unfortunately, we have no way of checking NixOS options from a package -- they are intentionally decoupled. I suppose there would be a helpful enough runtime error so the user knows that (s)he needs S3TC.

(To elaborate on above, I don't know if there are any other places where MyGUI is used, and how often -- it's difficult to assess whether we want to build a special version for me.)
