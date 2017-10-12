From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Watchman on OS X doesn't build with FSEvents
Date: Thu, 12 Oct 2017 17:24:25 +0000
Message-ID: <14309.c336207509@nixpkgs.nixlore.dev>
In-Reply-To: <14309@nixpkgs.nixlore.dev>
References: <14309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14309#issuecomment-336207509
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the fundamental issue here is that the public CF projects don't define `CFFileDescriptorRef`, probably due to overzealous redaction and nobody ever noticing before. Someone needs to file a bug with the swift project to request that their Foundation project (now where CF lives) include the missing header file, and then we'll be all set.
