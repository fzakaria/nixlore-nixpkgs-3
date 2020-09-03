From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to override footprint, symbol and 3d model locations
Date: Thu, 03 Sep 2020 00:55:40 +0000
Message-ID: <85456.c686166622@nixpkgs.nixlore.dev>
In-Reply-To: <85456@nixpkgs.nixlore.dev>
References: <85456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85456#issuecomment-686166622
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you mentioned that you would override versions.nix. However, because versions is imported in a let block, I don't see a way to overlay this.

i meant my approach if i wanted to mix and match libraries would be to edit the `versions.nix` file in my nixpkgs checkout (i hope there is a nix native way to change either the content or which file is used, but haven't considered that)  
or if i had a local library i wanted to use, add it to kicad via the GUI  

> this still suffers from the library files not being writable

as long as the library files are distributed by nix, that's always going to be the case?
i don't think the library files are supposed to be writable, my approach if i want to change a something in them is to make add a modified version as a project specific library, which accompanies the project and is writable

> Do you see any significant downside to it?

if it fulfills the needs of a user that is not met by the current package, it's probably worth a bit of 'clutter'
