From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cipher: init at 2.0.0
Date: Sat, 05 Oct 2019 12:15:02 +0000
Message-ID: <70386.r297789203@nixpkgs.nixlore.dev>
In-Reply-To: <70386@nixpkgs.nixlore.dev>
References: <70386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70386#pullrequestreview-297789203
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I noticed this package uses `xdg-open` in its desktop file
* https://github.com/arshubham/cipher/pull/44

Can you replace `xdg-open` with a hardcoded path `${xdg_utils}/bin/xdg-open`?
You'd need to use `substituteInPlace` in `postPatch`.
