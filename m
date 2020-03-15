From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/opengl: consider enabling S3TC by default
Date: Sun, 15 Mar 2020 02:43:29 +0000
Message-ID: <82627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82627
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`hardware.opengl.s3tcSupport` currently defaults to false, with an explanation that S3TC texture compression may require a patent license in some locations.

However, all the information I can find online says that S3TC patents expired in 2017, and a lot of major linux distros now ship S3TC on by default. Apparently this makes a significant difference for gaming.

AFAICT, the original S3TC switch dates back to ~2014, so it was correct at the time. But it looks like we could remove it now, and just turn on S3TC whenever OpenGL is enabled - or at least turn it on by default.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82627
