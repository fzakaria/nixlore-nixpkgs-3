From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Tue, 05 Feb 2019 16:45:12 +0000
Message-ID: <55276.c460711118@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-460711118
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good solution to the problem as it can likely make mixing applications linked against different glibc versions impossible. This is in my opinion worse then breaking the mdns resolver. I don't see how an `ld.so.conf` would help with ABI incompatibilities (which we currently also disable).
