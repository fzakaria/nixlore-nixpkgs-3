From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] VDPAU and VA-API fixes, Mesa update
Date: Tue, 26 Jan 2016 10:02:08 +0000
Message-ID: <12616.c174937054@nixpkgs.nixlore.dev>
In-Reply-To: <12616@nixpkgs.nixlore.dev>
References: <12616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12616#issuecomment-174937054
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the story is as follows: while testing #12577 I saw an error in the console about not being able to find VDPAU drivers (32-bit). I got curious, remembering that I used `libvdpau-va-gl` for that on Arch to bridge to VA-API. Patches followed... So while for me it doesn't improve much (my video players of choice support both VDPAU and VA-API), I think this can e.g. allow one to enable hardware acceleration in Flash Player via the bridge. Also I like the cleanup ~_^.

See https://gist.github.com/abbradar/8ff5eeed25cb828cb4df for `vainfo` and `vdpauinfo` outputs.
