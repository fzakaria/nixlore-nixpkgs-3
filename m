From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldeveloper: 17.4.1.054.0712 -> 18.2.0.183.1748
Date: Sun, 19 Aug 2018 11:28:39 +0000
Message-ID: <44624.c414121182@nixpkgs.nixlore.dev>
In-Reply-To: <44624@nixpkgs.nixlore.dev>
References: <44624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44624#issuecomment-414121182
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you for your effort regarding my change and the introduction of Darwin support for `sqldeveloper`!

> I can imagine there's usecases where people might need to use the 18.x version too, even having to manually download yet another binary is not that appealing.

Agreed! I tried to get SQL developer v18 work with OpenJDK, but didn't manage to because of several JavaFX issues which is why I decided to use OracleJDK for now, I know that this isn't optimal though :/

> I'd like to keep sqldeveloper usable for Darwin users, and given we don't support oraclejdk on that platform in nixpkgs, I'm not very keen on making 18.2 default for now, but keep it as a separate derivation.

I didn't know about this as I'm not an OS X user, but yes, it would be a wrong decision to drop Darwin support again.

> I rebased your commit, splitted it separate 18.2.nix file, exposed it in top-level as sqldeveloper_18, and added myself and you as maintainers ;-)
You can find the changes at https://github.com/flokli/nixpkgs/tree/sqldeveloper-18.2 . Let me know if this works for you :-)

I just checked your branch out and built it locally - works fine!
I'll close this now, feel free to ping me when opening a PR from your sqldeveloper branch against Nixpkgs master :)
