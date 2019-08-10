From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Sat, 10 Aug 2019 05:07:24 +0000
Message-ID: <65314.c520118767@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-520118767
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil

Firstly, I think everybody here agrees than a global `stateVersion` is a hack which should be eventually removed.

Secondly, modules using `stateVersion` should check it explicitly, if they don't I would consider it a bug.

Hence

> If this was done with the module list thing,

(or any other listed non-mandatory method)

> people could suddenly have to set `stateVersion` when they update their NixOS.

but only if they use something that depends on it, which is the point.

> we should just rip it off in one swoop by making `stateVersion` mandatory

Firstly, concerning `systemd-timesync` use of `stateVersion` in `nixos/modules/system/boot/timesyncd.nix`, I don't see why that piece of code can't be made unconditional. It looks like a migration script that will work for both old and new version of the package to me. (Since the old version of `systemd-timesyncd` can just regenerate the old directory, there's nothing of essence stored there anyway. Though, if you boot into an older release it might create some junk on the second migration, but that seems easy to fix with one more conditional around the line doing `mv`.)

Which brings us back to the point that most systems should not, and with `systemd-timesyncd` fixed would not, ever use `stateVersion`. Currently `stateVersion` is used in conditional expressions in just a handful of services. Most uses of `stateVersion` in `nixos` tree are assignments to it to "avoid warnings during eval" and similar reasons, which is rather meh, IMHO.

In short, I think that making it mandatory is counterproductive. By making it mandatory we will just make it harder to remove.

After some more thinking about this I reverted to the opinion that copy-pasting edited warnings from 1f0b6922d3c2de3da235a7075d0d3cb9255b7cd7 to modules using it should be better than any new infrastructure. Those copy-pasted pieces will just eventually turn into warnings/assertions for modularized `stateVersion`.

I.e. I vote for simple copy-paste.

@danbst

Well, adding some runtime checks that would check that on-disk `stateVersion` is equal to `stateVersion` of `configuration.nix` would be useful, but I don't see how we could ever remove it from `configuration.nix` eval altogether.

Because, in general, we can't just migrate on-disk service state a-la database schema migration because users can boot into older generations of their NixOS systems and booting into a newer one without explicit `stateVersion` could cause backward-incompatible migration for the older ones. (Which, I claim, is not the case for `systemd-timesyncd` issue above, especially since it does not store anything of essence in its state anyway.)
