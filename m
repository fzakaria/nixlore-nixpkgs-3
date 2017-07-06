From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGithub doesn't work with fetchSubmodules when using tag as rev
Date: Thu, 06 Jul 2017 15:59:32 +0000
Message-ID: <27180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27180
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying

```nix
  src = fetchFromGitHub {
    owner = "KDAB";
    repo = "hotspot";
    rev = "v1.0.0";
    sha256 = "09ly15yafpk31p3w7h2xixf1xdmx803w9fyb2aq7mhmc7pcxqjsx";
    fetchSubmodules = true;
  };
```

But when building I just get `Bad commit hash or bad reference.`.

It works when I change to an explicit SHA (`rev = "352687bf620529e9887616651f123f922cb421a4";`).

It also works when I remove `fetchSubmodules = true;`.

---

CC @copumpkin; original support for `fetchSubmodules` in `fetchFromGithub` was added in #15559

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27180
