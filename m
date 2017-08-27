From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Sun, 27 Aug 2017 18:54:50 +0000
Message-ID: <28053.c325217161@nixpkgs.nixlore.dev>
In-Reply-To: <28053@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#issuecomment-325217161
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 2 is fixed, and 3 can probably be fixed in the same way (
https://github.com/NixOS/nixpkgs/pull/28053/commits/a90255573472bf5fc85a6dbf89edebc244c11432)

geoclue is now failing with (not sure what that is about)

```
Aug 27 19:43:13 nixos geoclue[1357]: Failed to query location: Error resolving “location.services.mozilla.com”: Name or service not known
``` 
`gnome-logs` does start for me. Can you try again?

`ibus-setup` looks like it'll require to fix the manual python wrapping. Maybe we can use a `buildEnv.override`?

the remaining dbus and gdm issues look like tough nuts to crack. I've spent the time I have, can re-visit maybe mid next week or next weekend.
