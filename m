From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoneminder: 1.32.3 -> 1.34.3
Date: Sat, 22 Feb 2020 03:36:10 +0000
Message-ID: <79488.c589913561@nixpkgs.nixlore.dev>
In-Reply-To: <79488@nixpkgs.nixlore.dev>
References: <79488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79488#issuecomment-589913561
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this PR with a few changes. It should be ready to merge after review.

Updated to [1.34.3](https://github.com/ZoneMinder/zoneminder/releases/tag/1.34.3).
Added a fix for improper timezone detection.

As far as automatic schema updates. I think we should do this only if `services.zoneminder.database.createLocally` is enabled. Zoneminder can be used with multiple instances backed by the same remote database--and we almost surely do not want to do automatic updates in that case. Conditionally updating the schema if it is a local database is also what upstream does in their [debian postinstall script](https://github.com/ZoneMinder/zoneminder/blob/c29f2cb8cfec536e444af85f71fde66ed4e58c82/distros/debian/postinst).

The UI issue was a result of zoneminder's "cache busting". They create symlinks in `/var/cache/zoneminder` to the js/css files, where the symlink has the timestamp of the destination file in the filename. This was intended to ensure that newer files would get a different URL. However, in the nix store, the files all have the timestamp "1". So when I upgraded, these symlinks would still point to the old version of zoneminder, and were not replaced. My solution was to patch the symlink filename calculation to replace the timestamp with just the hash of the zoneminder source.
