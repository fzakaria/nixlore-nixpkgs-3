From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm: adopt, Qt{4->5}, {2->3}1.3, patch rpath, clean-up closure
Date: Sat, 14 Mar 2020 23:39:20 +0000
Message-ID: <82427.c599148138@nixpkgs.nixlore.dev>
In-Reply-To: <82427@nixpkgs.nixlore.dev>
References: <82427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82427#issuecomment-599148138
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clementine builds again now. There's still at least one issue left, though.

Like some programs (foolishly) tend to do, ProjectM copies its global config file and uses it as a local config file. Afterwards, settings from the local file are prioritized over global ones. This includes the preset path. Which points to the nix store.

This means we're back to not finding all the presets after the store path has changed once. I can either ask upstream or come up with a patch, although I'm not sure how we would like this to behave, because custom preset directories are a legitimate configuration.
