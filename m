From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutableUsers break if you have password file on a non-root partition
Date: Sat, 15 Nov 2014 14:17:34 +0000
Message-ID: <4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4990
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They've worked previously, I suppose something had changed between recent channel releases. It wasn't working earlier really, too -- it reported "cannot open file" on each boot. We might need to mount everything before regenerating passwd/shadow, but this might break nice boot speed improvements systemd gives us because of mounts starting in parallel with services.

Maybe things just need to stay that way.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4990
