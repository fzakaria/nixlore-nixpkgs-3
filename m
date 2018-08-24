From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: move darwin ad hoc code to darwin patch
Date: Fri, 24 Aug 2018 09:18:10 +0000
Message-ID: <45512.c415703178@nixpkgs.nixlore.dev>
In-Reply-To: <45512@nixpkgs.nixlore.dev>
References: <45512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45512#issuecomment-415703178
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch has hardcoded line numbers

Uh, what? Can we please *not* hardcode line numbers?


> If that is the case, moving the patch from general to Darwin specific will fix the Linux build, but will break the Darwin build.

If it is written in a way that might break one build but not fix the other, it should doubly not be inside the general configuration.
