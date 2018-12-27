From: "justinwoo" <justinwoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide builder or tool for Electron
Date: Thu, 27 Dec 2018 23:25:17 +0000
Message-ID: <46382.c450251972@nixpkgs.nixlore.dev>
In-Reply-To: <46382@nixpkgs.nixlore.dev>
References: <46382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46382#issuecomment-450251972
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came to this issue from Google looking for ways to wrap Electron apps also, and it seems like a standard that has emerged is to borrow from the libPath in atomEnv: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/atom/env.nix

Such that one example of getting the rpath for applying patchelf on a given binary of a electron app could be done like so:

https://github.com/justinwoo/azuredatastudio-nix/blob/25fc74f75ac07a21613adcbaffb2af267da4a969/default.nix#L20-L31

Hopefully this helps the next person searching for this.
