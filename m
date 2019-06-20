From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Thu, 20 Jun 2019 20:46:44 +0000
Message-ID: <63494.c504176793@nixpkgs.nixlore.dev>
In-Reply-To: <63494@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#issuecomment-504176793
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The user still need to run why3 config --detect as usual, but nothing else fancy.

Hmm, one of my goals was to avoid having the user run `why3 config --detect`. This is because if you are installing different versions of `why3`, you run into problems if you forgot to delete and regenerate your config, and I wanted `nix` to handle that for you.

> I would have put them directly in the why3-config binary (src/driver/autodetection.ml), but I forgot that why3 is just a dependency of the second package.

Although I'd like to avoid it, we can still modify the `why3` that is passed to us with some kind of patch that we generate, forcing it to be recompiled from source. In some ways that's actually cleaner.
