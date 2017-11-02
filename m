From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Thu, 02 Nov 2017 20:41:24 +0000
Message-ID: <31137.c341551626@nixpkgs.nixlore.dev>
In-Reply-To: <31137@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#issuecomment-341551626
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 This is probably due to some install script. I've disabled those and forced `npm` to install only production dependencies (reduces size and potentially less prone to breakage) but for all platforms (previously e.g. Linux-specific dependency would not be fetched on macOS which leads to a different checksum).

Now there should be very little surface for non-determinism. Could you please try again?
