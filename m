From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sun, 22 Mar 2020 15:17:49 +0000
Message-ID: <81079.c602224278@nixpkgs.nixlore.dev>
In-Reply-To: <81079@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#issuecomment-602224278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the issue is that extension imports clutter in the utils, and then imports utils in prefs.js, even though the functions using clutter might not be used in prefs.

From GNOME IRC

> if you're adding stuff to gnome-shell, you'll use clutter
> if you're adding preferences, you'll use gtk

so we might want to patch Utils to import clutter only in the function that uses it:

Move https://github.com/gufoe/text-translator/blob/2992bb34574c366f602056f0d3eadb48ebc988b3/utils.js#L10 to https://github.com/gufoe/text-translator/blob/2992bb34574c366f602056f0d3eadb48ebc988b3/utils.js#L130
