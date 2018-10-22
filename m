From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Mon, 22 Oct 2018 18:11:00 +0000
Message-ID: <48733.c431919857@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-431919857
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill 

Yeah, I guess we all have a threshold for accepting a hash identity and for me it's somewhere between crc32 and sha256. :)

It looks like `disk_cache_get_function_identifier` is "only" used in:

- nouveau
- r600
- radeonsi

RADV/ANV actually seem properly merge the hash, e.g. https://gitlab.freedesktop.org/mesa/mesa/blob/master/src/amd/vulkan/radv_device.c#L60

That sort of implies that it's on it's way out, and just left for compatibility with the timestamp method.  Given that, I probably wouldn't complain about it being 32-bit, but 8-bit is just asking for trouble.

It might be worth keeping our hash key patch until this gets resolved upstream.  Do you know if it has conflicts?
