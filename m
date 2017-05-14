From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: using namespaces/capabitilites to sandbox apps
Date: Sun, 14 May 2017 04:53:21 +0000
Message-ID: <25775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25775
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no security expert and I don't know much about capabilities/linux namespaces, so maybe this is all obviously stupid, or unpractical, or already exists in some form. If that's the case please let me know.

Is there/should there be a way to have all/most apps release all the capabilities they don't need (such as reading/writing certain parts of the filesystem hierarchy, seeing certain processes, performing certain network operations, etc.), maybe by creating wrappers that launch these apps? Maybe these wrappers could be generated/configured by nix scripts?

The goal would be to limit damage in case one app is vulnerable, and sometimes even to prevent the vulnerability from being exploitable at all. Also this would document to the user what apps can do what (kind of like in the Android appstore).

Thoughts?

cc @grahamc @cleverca22 @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25775
