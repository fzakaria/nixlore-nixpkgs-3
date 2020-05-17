From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Sun, 17 May 2020 22:26:40 +0000
Message-ID: <85827.c629870154@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#issuecomment-629870154
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I marked this as draft for a few days while I refactored how it packages and consumes its Oil-shell dependency. Not super relevant, but the main changes are:

- It previously built from a fork of Oil where I fixed a few issues and added a setup.py, but I collapsed these changes into a set of patches maintained in the resholved repo. It now builds against a commit in the official repo.
- Oil isn't structured with being turned into a Python package in mind, so I also hacked through forcing an `oil` namespace on its subpackages, which were previously just leaking into the Python package namespace. Some of them have very generic names (like core, misc, frontend, tools, etc.) so I've been a little concerned about them causing namespace clashes. To make this work (without patching all of the oil source) resholved now rewrites oil's imports.
