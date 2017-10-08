From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: go: cycle detected in the references of ... (a private go package)
Date: Sun, 08 Oct 2017 10:14:27 +0000
Message-ID: <18131.c334996412@nixpkgs.nixlore.dev>
In-Reply-To: <18131@nixpkgs.nixlore.dev>
References: <18131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18131#issuecomment-334996412
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deedrah Indeed, this doesn't happen on linux because the binary is patched after the build with `patchelf --shrink-rpath`. Since libraries are generally not linked that way on darwin we can get rid of the rpath entries (not just for go packages). https://github.com/NixOS/nixpkgs/pull/30150
