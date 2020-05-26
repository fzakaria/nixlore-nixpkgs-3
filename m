From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Tue, 26 May 2020 20:02:59 +0000
Message-ID: <88213.c634249244@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-634249244
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer yes, directly invoking `ld-linux-x86-64.so.2` yields the same error. `readelf` tells me that it has a RUNPATH of `[]`.

`readelf` on a working `ld-linux-x86-64.so.2` reports no RUNPATH at all, so perhaps there's a distinction between an empty RUNPATH and no RUNPATH.
