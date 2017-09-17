From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2016.11.5 -> 2017.7.1, patch fix
Date: Sun, 17 Sep 2017 23:42:06 +0000
Message-ID: <29020.c330102161@nixpkgs.nixlore.dev>
In-Reply-To: <29020@nixpkgs.nixlore.dev>
References: <29020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29020#issuecomment-330102161
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I already had patched Salt to 2017.7.1 locally and have been using it for a while and forgot, so the Salt update itself LGTM.

In general it's reasonable to run Salt between machines of differing OSes and/or `libcrypto` versions, so I think the fix here will need to be on the NixOS side. There is already an currently-buggy upstream patch to make `find_library` return absolute paths (https://bugs.python.org/issue21042) - IMO the best path forward would be to fix that patch up enough to make it work for NixOS. Whatever we do is going to be involved, so please split that to a separate issue or PR so we can get the Salt update merged.
