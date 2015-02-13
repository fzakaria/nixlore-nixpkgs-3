From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Link against lua correctly
Date: Fri, 13 Feb 2015 17:17:32 +0000
Message-ID: <6311.c74289898@nixpkgs.nixlore.dev>
In-Reply-To: <6311@nixpkgs.nixlore.dev>
References: <6311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6311#issuecomment-74289898
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelteon I understand that it differs; mostly just trying to get at "why is it different"/"does it need to be"? For example, let's say I write a library down the line that links against lua: do I need to always use pkg-config? Do I need to be aware of numbers on my dylib? I'm pretty sure most things link against it just with `-llua`, and I'd say that if the darwin build of lua doesn't produce something that can work with that, it's probably broken.

Another way to look at it is that version numbers of any sort don't really belong in a derivation's output, at least not in a way that affects functionality.
