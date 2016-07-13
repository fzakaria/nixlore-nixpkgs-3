From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: make ctrl-alt-del target configurable.
Date: Wed, 13 Jul 2016 14:11:06 +0000
Message-ID: <16911.c232367011@nixpkgs.nixlore.dev>
In-Reply-To: <16911@nixpkgs.nixlore.dev>
References: <16911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16911#issuecomment-232367011
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: Having a machine shutdown/poweroff (especially when it comes to virtual machines) is a valid option IMO. For example, we have a lot of headless VMs running under Qemu. We want to trigger a clean poweroff from the outside. Qemu's monitor can automatically send ctrl-alt-del to the VM's console if instrumented appropriately. The only thing  missing is a configurable response to ctrl-alt-del.

Good ol' sysvinit also has an option in /etc/inittab to select the action triggered by ctrl-alt-del.

See the discussion in #12612 why we need an extra option here with the current systemd layout.
