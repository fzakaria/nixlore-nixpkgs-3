From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] crashplan:Bump version, make it all work, and for good measure adopt the package.
Date: Wed, 23 Dec 2015 17:20:26 +0000
Message-ID: <11909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11909
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actively use crashplan, so there's a good chance I'll keep it working.

Bugfixes:
- Crashplan no longer crashes on startup.
- Further, the crashplan service is run as a non-root user.

Open questions:
- Does it really work? I had to manually change the backup target from /home/crashplan to /var/lib/crashplan/ in the UI, but as per the commit message, that might just be me.
- The wrapper script is a little ugly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11909
base-commit: 354eb9e911e0d84f8e0dd40ca72a9a2b67bc81e9
