From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Postgresql: multiple instances, OpenSSL, flexible configuration
Date: Tue, 09 Dec 2014 12:51:44 +0000
Message-ID: <5271.c66277912@nixpkgs.nixlore.dev>
In-Reply-To: <5271@nixpkgs.nixlore.dev>
References: <5271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5271#issuecomment-66277912
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Rather than .instances I'd go straight for `services.postgresql.<instance>`, as with containers. The user would certainly get an error anyway from using e.g. `services.postgresql.enable`, so breaking the interface shouldn't be a big problem especially after 14.12 has been branched.

In addition, I'd like to suggest an helper function e.g. `multipleInstances = serviceOpts: ...`. Many services like pgsql can benefit from this and have a consistent interface for all other services for free.
In fact, I'm tempted to have `xserver.<instance>` where instance would be the vt name.
