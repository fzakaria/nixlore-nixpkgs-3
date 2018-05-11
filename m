From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release Notes for 18.03 do not tell how to upgrade
Date: Fri, 11 May 2018 19:25:50 +0000
Message-ID: <40351.c388462428@nixpkgs.nixlore.dev>
In-Reply-To: <40351@nixpkgs.nixlore.dev>
References: <40351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40351#issuecomment-388462428
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `system.stateVersion` correctly is tricky because it requires keeping track of the history of changes which are controlled by `system.stateVersion`. 

For instance, in 17.09 the default version of postgres was changed so `stateVersion = "17.03"` is used to keep the old postgres and hence allow postgres to read the existing database files. So, lets say you're using postgres and decide to keep it the same, so you leave `system.stateVersion` alone. 

Then comes the next release which states that `stateVersion` affects `matrix-synapse`. If you don't use `matrix-synapse` you may be inclined to think that setting `stateVersion` to 18.03 is safe, when in fact it's not because because the `system.stateVersion` rules from the previous release could still be in play.

One way to handle this (for now) is to maintain a `system.stateVersion` matrix; A (HTML) table which shows the possible `system.stateVersion` values and what they do. That way such important information is not buried in years-worth of release notes.

The real way to fix this is to have Nix support for package deprecation. That way package devs have a way to programmatically say *please don't use this package anymore, use this instead, and please do so before upgrading to the next release.* But thus far I've found it quite challenging to crack this nut.
