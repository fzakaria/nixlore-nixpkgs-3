From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Thu, 05 Jun 2014 19:46:57 +0000
Message-ID: <2837.c45265284@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45265284
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I've mostly copied @shlevy patch, also I've opted for unsafeOverrides which should be more nixish (and easier to find) than updates.
In particular I've changed the description, added the type and used original/replacement instead of old/new attribute names.
I've successfully switched the system to use openssl 1.0.1h apparently on the system, except for user environments. All services have restarted successfully including sshd.
However, I'm wondering if instead of system activation, it should be in nixpkgs config. Shouldn't it be possible to replace dependencies also in user environments that way?
