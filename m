From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmus: MPRIS is disabled
Date: Thu, 07 Mar 2019 09:31:19 +0000
Message-ID: <56813.c470451951@nixpkgs.nixlore.dev>
In-Reply-To: <56813@nixpkgs.nixlore.dev>
References: <56813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56813#issuecomment-470451951
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't entirely sure on `buildInputs` vs `nativeBuildInputs` in this case because MPRIS is an optional runtime feature, but it's only available if `systemd/sd-bus.h` is there at compile time.

If I understand things correctly, putting systemd into `nativeBuildInputs` results in something like: "We aren't forcing people to run systemd, but if it's already there, cmus can take advantage of it to support MPRIS."

Does that make sense?
