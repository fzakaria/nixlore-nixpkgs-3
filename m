From: "aurelivia" <aurelivia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Thu, 19 Feb 2026 12:50:30 +0000
Message-ID: <475318.c3927089104@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-3927089104
X-GitHub-Login: aurelivia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260219125030.j8Fk2EUnS6tBGGKD_sKq__XJN7chlaEz6Pd0fOdwfFQ@z>

Well, that's the opposite of what I've got, so that sucks... This wasn't actually brought on by WebGPU specifically, I was trying to get hardware acceleration to work to overcome the ongoing ffmpeg issues. Interestingly, I tried hitting the glxtest binary directly in all three packages, firefox, waterfox, and librewolf, and they all complain about missing libraries, yet the other two work. I've also copied the same prefs.js across all three so everything should be set up there properly too.

So far I've tried tracking down the libs that it seems to want and adding them to the build inputs to no avail, but if this isn't reproducible for you, then I suspect I have issues elsewhere, though I've tried on two machines with the same result so I'm not sure where it would be, and what specifically about my environment would affect waterfox and not the other two...
