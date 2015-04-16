From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix-managed mutable state?
Date: Thu, 16 Apr 2015 20:21:41 +0000
Message-ID: <7420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7420
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a poor place to collect general ideas on the topic, but I'm going to try anyway:

It seems like a fairly common pattern is to need a place to store mutable data. Perhaps you're spinning up a NixOS service that needs a state directory, or a user's home folder, or even `/var/log`. It seems like we could capture the "essence" of what characteristics each of those needs and make another hash-flavored name for it in a "mutable nix store", along with policies for how to initialize the state, back it up, upgrade it, etc.

It makes me pretty sad right now to have my services need a random unmanaged location on disk to store things which have data that can be succinctly described as "only myservice.service needs read/write access, it can live on a noexec partition, and it should be initialized to be empty, and it can be recreated on the fly so there's no need to back it up". Of course, it would be in a separate location than the usual store because the current one can be safely assumed to be read-only.

Has someone already thought about these sorts of questions? It feels like there's a lot of potential here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7420
