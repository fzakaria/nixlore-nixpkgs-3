From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos filesystems: unify special filesystems handling
Date: Thu, 18 Aug 2016 23:26:05 +0000
Message-ID: <17822.c240886857@nixpkgs.nixlore.dev>
In-Reply-To: <17822@nixpkgs.nixlore.dev>
References: <17822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17822#issuecomment-240886857
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've redone this to unify options of all special filesystems in all places. Quoting commit message:

Add new internal config option `boot.specialFileSystems` is added which holds a
shell snippet with filesystems that need to be mounted very early (i.e. in
initrd).  Filesystems are listed via calls to an undefined `specialMount`
function, which is expected to be caller-specific. This option is used by
stage-1, stage-2 and activation script to set up and remount those filesystems.
Options for them are updated according to systemd defaults.
