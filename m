From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improvements for declarative nixos containers
Date: Tue, 04 Oct 2016 16:48:28 +0000
Message-ID: <3021.c251444965@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021#issuecomment-251444965
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be clear:

> Use unique service units for each container rather than using templates (containers@xxx) to work around reloading issues.

this is already in master (https://github.com/NixOS/nixpkgs/pull/14018)

> Fix triggering of switching to new container configuration when the container's config has changed.

still to be addressed (as explained in https://github.com/NixOS/nixpkgs/pull/3021#issuecomment-46631775)

> Add new options: macvlanInterface, macvlanAddress and macvlanPrefixLength to enable a macvlan nterface within the container (eth1).
> 
> Do not force a veth pair to be created when privateNetwork is
> true (Sometimes you just want to isolate the container).
> 
> veth pairs are now created only when localAddress or hostAddress
> are set.

still to be addressed

> Add a wantedBy option so that you can control when the container
> unit should be started (defaults to multi-user.target).

I _think_ it is possible to set `wantedBy` now through `lib.mkOverride`, but haven't checked that.

> allow setting of additional container capabilities via 'grantCapabilities' option. This enables you to run more priviledges containers for example those that must access other /dev items

this is done in https://github.com/NixOS/nixpkgs/pull/18822/commits/0d1e1b1810081f8fb6496e2879bfa8326d79e580 as `additionalCapabilities`
