From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Sat, 07 Apr 2018 17:53:27 +0000
Message-ID: <38485.c379487418@nixpkgs.nixlore.dev>
In-Reply-To: <38485@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#issuecomment-379487418
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK my bad with the ARM example. But if we had this, would we have needed to implement that in Nix?

Yes we would because the ARM version affects `uname -m` output and thus what `builtins.currentSystem` returns.

> It's not like we do the same for i686 i386

Yes we do, actually. If you boot with an old enough processor, `uname -m` will return e.g. `i586` which would mean `builtins.currentSystem` will start returning `i586-linux`. (So effectively, we don't support such ancient systems).

> Also, concretely, there is more in https://github.com/NixOS/nixpkgs/blob/master/lib/systems/default.nix#L20-L46 here than system and platform. We need to allow specifying that stuff in NixOS somehow.

But most people don't have any need to change them from the defaults. The existing interface works just fine for them.
