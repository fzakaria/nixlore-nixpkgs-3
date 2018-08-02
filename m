From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Thu, 02 Aug 2018 22:54:35 +0000
Message-ID: <44183.c410092822@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-410092822
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, funny story.

I started bisecting mesa.  marked 18.1.2 as bad, 18.0.3 as good.  Figured out the least painful way of testing, which ended up just being a full `nixos-rebuild test` with `fetchgitLocal` for mesa.  I disabled 32-bit drivers and it was only a few minutes per-iteration (no reboot required after a good test).

I had a mix of good and bad (always the same hang) results, but on a particular bad one I had to reboot and noticed that X wouldn't start on my baseline configuration.  I thought that was odd, so I tried the configuration I'd been using for the last several weeks, and X wouldn't start there either.

That's when I remembered `.cache/mesa_shader_cache`.  I booted into multi-user.target, ran `sudo rm /root/.cache/mesa_shader_cache`, started X, and it worked.

I figured I had blown the bisection by not clearing the cache.  So I made a note of the bad tests in the log, and continued testing while clearing the cache each time.  All the rest were good, and I landed on a previously bad commit that worked after clearing the cache.

I checked out 18.1.2 again, cleared the cache, and it worked.  I reverted all my mesa hacks (back to 18.1.4 from master), cleared the cache, and it worked.

I've run into the odd problem with the shader cache before, but I've only ever had to clear `~/.cache/mesa_shader_cache`, and I've only ever had problems when I've been building my own mesa, never with official releases.
