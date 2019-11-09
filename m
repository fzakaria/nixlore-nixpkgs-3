From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ceph: run unprivileged, use state directories, handle non-initialized clusters without config switch
Date: Sat, 09 Nov 2019 15:56:02 +0000
Message-ID: <72603.r314564672@nixpkgs.nixlore.dev>
In-Reply-To: <72603@nixpkgs.nixlore.dev>
References: <72603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72603#pullrequestreview-314564672
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Its much cleaner to ensure that a daemon doesn't start when not initialized by actually coupling the unit with its state directory than simply let the daemon crash.

Also as @flokli stated in a discussion on IRC, systemctl status will explicitly tell the user now why it didn't start, instead of hoping that the user can deduce that from the errors.

Reviewed-by: lejonet <lejonet@users.noreply.github.com>
