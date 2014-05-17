From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix -G delimiter in call to useradd
Date: Sat, 17 May 2014 04:50:43 +0000
Message-ID: <2675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2675
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -G flag to `useradd` is currently broken when using `users.mutableUsers=true`; it currently separates groups by space, where it should use use a comma between each group.

You can see the effect by looking at my activation script before applying this fix:
https://gist.github.com/cstrahan/805050545a13a0e1cfcd#file-activate-sh-L52

I've manually tested this with both zero and more than one user. How would one go about writing an automated test for this case?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2675
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
